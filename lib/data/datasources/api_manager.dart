import 'package:dio/dio.dart';
import 'package:newsly/core/errors/app_failure.dart';
import 'package:newsly/data/models/news_model.dart';
import 'package:newsly/data/models/source_model.dart';
import 'package:newsly/domain/entities/news_page.dart';

/// Remote data source wrapping NewsAPI v2 HTTP endpoints.
class ApiManager {
  static const String _baseUrl = 'https://newsapi.org/v2';

  final String _apiKey;
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  ApiManager(String apiKey) : _apiKey = apiKey.trim() {
    if (_apiKey.isNotEmpty) {
      _dio.options.headers['X-Api-Key'] = _apiKey;
    }
  }

  bool get hasApiKey => _apiKey.isNotEmpty;

  void _ensureApiKey() {
    if (!hasApiKey) {
      throw const AppFailure(
        'NewsAPI key is not configured. Pass --dart-define=NEWS_API_KEY=<key>.',
        isMissingApiKey: true,
      );
    }
  }

  AppFailure _mapDioException(DioException e) {
    final int? code = e.response?.statusCode;
    final dynamic data = e.response?.data;
    String? apiMessage;
    if (data is Map<String, dynamic>) {
      final dynamic raw = data['message'];
      if (raw is String && raw.trim().isNotEmpty) {
        apiMessage = raw.trim();
      }
    }

    if (code == 401 || code == 403) {
      return AppFailure(
        'API authentication failed. Check your NEWS_API_KEY configuration.',
        statusCode: code,
      );
    }
    if (code == 429) {
      return AppFailure(
        'NewsAPI rate limit reached. Please try again shortly.',
        statusCode: code,
      );
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return AppFailure(
        'Connection error. Please check your internet connection.',
        statusCode: code,
      );
    }
    return AppFailure(
      apiMessage ?? 'Failed to load news.',
      statusCode: code,
    );
  }

  List<NewsModel> _parseArticles(dynamic rawList) {
    if (rawList is! List) return const [];
    return rawList
        .whereType<Map<String, dynamic>>()
        .map(NewsModel.fromJson)
        .where(
          (NewsModel article) =>
              article.title.trim().isNotEmpty &&
              article.title.trim() != '[Removed]' &&
              article.url.trim().isNotEmpty,
        )
        .toList();
  }

  Future<List<SourceModel>> getSources({
    required String category,
    String language = 'en',
  }) async {
    _ensureApiKey();
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/top-headlines/sources',
        queryParameters: {
          'category': category,
          'language': language,
        },
      );

      final dynamic rawSources = response.data?['sources'];
      if (rawSources is! List) return const [];

      return rawSources
          .whereType<Map<String, dynamic>>()
          .map(SourceModel.fromJson)
          .where(
            (SourceModel s) => s.id != null && s.id!.trim().isNotEmpty,
          )
          .toList();
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<List<NewsModel>> getNewsBySourceId({
    required String sourceId,
    String language = 'en',
    int page = 1,
    int pageSize = 20,
  }) async {
    final NewsPage result = await getNewsPageBySourceId(
      sourceId: sourceId,
      language: language,
      page: page,
      pageSize: pageSize,
    );
    return result.articles.cast<NewsModel>();
  }

  Future<NewsPage> getNewsPageBySourceId({
    required String sourceId,
    String language = 'en',
    int page = 1,
    int pageSize = 20,
  }) async {
    _ensureApiKey();
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/everything',
        queryParameters: {
          'sources': sourceId,
          'language': language,
          'page': page,
          'pageSize': pageSize,
          'sortBy': 'publishedAt',
        },
      );

      final data = response.data;
      final List<NewsModel> articles = _parseArticles(data?['articles']);
      final int totalResults = (data?['totalResults'] as num?)?.toInt() ?? 0;

      return NewsPage(
        articles: articles,
        totalResults: totalResults,
        page: page,
        pageSize: pageSize,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<NewsPage> getTopHeadlines({
    String? category,
    String country = 'us',
    int page = 1,
    int pageSize = 10,
  }) async {
    _ensureApiKey();
    try {
      final Map<String, dynamic> query = {
        'country': country,
        'page': page,
        'pageSize': pageSize,
      };
      if (category != null && category.trim().isNotEmpty) {
        query['category'] = category.trim();
      }

      final response = await _dio.get<Map<String, dynamic>>(
        '/top-headlines',
        queryParameters: query,
      );

      final data = response.data;
      final List<NewsModel> articles = _parseArticles(data?['articles']);
      final int totalResults = (data?['totalResults'] as num?)?.toInt() ?? 0;

      return NewsPage(
        articles: articles,
        totalResults: totalResults,
        page: page,
        pageSize: pageSize,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }

  Future<NewsPage> searchNews({
    required String query,
    String language = 'en',
    int page = 1,
    int pageSize = 20,
  }) async {
    _ensureApiKey();
    final String trimmed = query.trim();
    if (trimmed.isEmpty) {
      return NewsPage(
        articles: const [],
        totalResults: 0,
        page: page,
        pageSize: pageSize,
      );
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/everything',
        queryParameters: {
          'q': trimmed,
          'language': language,
          'page': page,
          'pageSize': pageSize,
          'sortBy': 'publishedAt',
        },
      );

      final data = response.data;
      final List<NewsModel> articles = _parseArticles(data?['articles']);
      final int totalResults = (data?['totalResults'] as num?)?.toInt() ?? 0;

      return NewsPage(
        articles: articles,
        totalResults: totalResults,
        page: page,
        pageSize: pageSize,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }
}
