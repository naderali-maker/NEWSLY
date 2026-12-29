import 'package:newsly/data/datasources/api_manager.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/entities/news_source.dart';
import 'package:newsly/domain/repositories/news_repository.dart';

/// Data-layer implementation of [NewsRepository] backed by [ApiManager].
class NewsRepositoryImpl implements NewsRepository {
  final ApiManager _apiManager;

  const NewsRepositoryImpl(this._apiManager);

  @override
  bool get hasApiKey => _apiManager.hasApiKey;

  @override
  Future<List<NewsSource>> getSources({
    required String category,
    required String language,
  }) async {
    final List<NewsSource> sources = await _apiManager.getSources(
      category: category,
      language: language,
    );
    // NewsAPI has very limited Arabic source listings; fall back to English
    // sources for the requested category when none are returned for 'ar'.
    if (sources.isEmpty && language != 'en') {
      return _apiManager.getSources(
        category: category,
        language: 'en',
      );
    }
    return sources;
  }

  @override
  Future<NewsPage> getArticlesBySource({
    required String sourceId,
    required String language,
    int page = 1,
    int pageSize = 20,
  }) async {
    final NewsPage result = await _apiManager.getNewsPageBySourceId(
      sourceId: sourceId,
      language: language,
      page: page,
      pageSize: pageSize,
    );
    // Many sources returned by the 'en' fallback only publish in English.
    if (result.articles.isEmpty && page == 1 && language != 'en') {
      return _apiManager.getNewsPageBySourceId(
        sourceId: sourceId,
        language: 'en',
        page: page,
        pageSize: pageSize,
      );
    }
    return result;
  }

  @override
  Future<NewsPage> searchArticles({
    required String query,
    required String language,
    int page = 1,
    int pageSize = 20,
  }) {
    return _apiManager.searchNews(
      query: query,
      language: language,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Future<Article?> getFeaturedArticle({
    String category = 'technology',
    String country = 'us',
  }) async {
    final NewsPage result = await _apiManager.getTopHeadlines(
      category: category,
      country: country,
      page: 1,
      pageSize: 5,
    );
    if (result.articles.isEmpty) return null;
    for (final Article article in result.articles) {
      if (article.imageUrl != null && article.imageUrl!.trim().isNotEmpty) {
        return article;
      }
    }
    return result.articles.first;
  }
}
