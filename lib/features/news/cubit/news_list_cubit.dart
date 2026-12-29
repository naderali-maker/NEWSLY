import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/errors/app_failure.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/usecases/get_articles_by_source.dart';

abstract class NewsListState extends Equatable {
  const NewsListState();

  @override
  List<Object?> get props => [];
}

class NewsListInitial extends NewsListState {
  const NewsListInitial();
}

class NewsListLoading extends NewsListState {
  const NewsListLoading();
}

class NewsListLoaded extends NewsListState {
  final List<Article> articles;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final String? loadMoreError;

  const NewsListLoaded({
    required this.articles,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  NewsListLoaded copyWith({
    List<Article>? articles,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    String? loadMoreError,
  }) {
    return NewsListLoaded(
      articles: articles ?? this.articles,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreError: loadMoreError,
    );
  }

  @override
  List<Object?> get props => [
        articles,
        page,
        hasMore,
        isLoadingMore,
        loadMoreError,
      ];
}

class NewsListEmpty extends NewsListState {
  const NewsListEmpty();
}

class NewsListError extends NewsListState {
  final String message;

  const NewsListError(this.message);

  @override
  List<Object?> get props => [message];
}

class NewsListCubit extends Cubit<NewsListState> {
  static const int _pageSize = 20;

  final GetArticlesBySourceUseCase _getArticlesBySource;
  String _sourceId = '';
  String _language = 'en';

  NewsListCubit(this._getArticlesBySource) : super(const NewsListInitial());

  Future<void> loadInitial({
    required String sourceId,
    required String language,
  }) async {
    _sourceId = sourceId;
    _language = language;
    emit(const NewsListLoading());
    try {
      final NewsPage result = await _getArticlesBySource(
        sourceId: sourceId,
        language: language,
        page: 1,
        pageSize: _pageSize,
      );
      if (isClosed) return;
      if (result.articles.isEmpty) {
        emit(const NewsListEmpty());
      } else {
        emit(
          NewsListLoaded(
            articles: result.articles,
            page: 1,
            hasMore: result.hasMore,
          ),
        );
      }
    } on AppFailure catch (e) {
      if (isClosed) return;
      emit(NewsListError(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const NewsListError('Failed to load articles.'));
    }
  }

  Future<void> refresh() => loadInitial(
        sourceId: _sourceId,
        language: _language,
      );

  Future<void> loadMore() async {
    final NewsListState current = state;
    if (current is! NewsListLoaded ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true));
    final int nextPage = current.page + 1;

    try {
      final NewsPage result = await _getArticlesBySource(
        sourceId: _sourceId,
        language: _language,
        page: nextPage,
        pageSize: _pageSize,
      );
      if (isClosed) return;
      emit(
        current.copyWith(
          articles: [...current.articles, ...result.articles],
          page: nextPage,
          hasMore: result.hasMore && result.articles.isNotEmpty,
          isLoadingMore: false,
        ),
      );
    } on AppFailure catch (e) {
      if (isClosed) return;
      emit(
        current.copyWith(
          isLoadingMore: false,
          loadMoreError: e.message,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        current.copyWith(
          isLoadingMore: false,
          loadMoreError: 'Failed to load more articles.',
        ),
      );
    }
  }
}
