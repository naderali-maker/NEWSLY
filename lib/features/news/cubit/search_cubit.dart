import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/errors/app_failure.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/usecases/search_articles.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {
  const SearchInitial();
}

class SearchLoading extends SearchState {
  final String query;

  const SearchLoading(this.query);

  @override
  List<Object?> get props => [query];
}

class SearchLoaded extends SearchState {
  final String query;
  final List<Article> articles;
  final int totalResults;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;

  const SearchLoaded({
    required this.query,
    required this.articles,
    required this.totalResults,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  SearchLoaded copyWith({
    List<Article>? articles,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return SearchLoaded(
      query: query,
      articles: articles ?? this.articles,
      totalResults: totalResults,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
        query,
        articles,
        totalResults,
        page,
        hasMore,
        isLoadingMore,
      ];
}

class SearchEmpty extends SearchState {
  final String query;

  const SearchEmpty(this.query);

  @override
  List<Object?> get props => [query];
}

class SearchError extends SearchState {
  final String query;
  final String message;

  const SearchError({required this.query, required this.message});

  @override
  List<Object?> get props => [query, message];
}

class SearchCubit extends Cubit<SearchState> {
  static const int _pageSize = 20;

  final SearchArticlesUseCase _searchArticles;
  Timer? _debounce;
  String _lastQuery = '';
  String _lastLanguage = 'en';

  SearchCubit(this._searchArticles) : super(const SearchInitial());

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  void onQueryChanged({
    required String query,
    required String language,
    bool immediate = false,
  }) {
    _debounce?.cancel();
    final String trimmed = query.trim();
    _lastQuery = trimmed;
    _lastLanguage = language;

    if (trimmed.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    if (immediate) {
      _executeSearch(query: trimmed, language: language);
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 400), () {
      _executeSearch(query: trimmed, language: language);
    });
  }

  Future<void> retry() async {
    if (_lastQuery.isEmpty) return;
    await _executeSearch(query: _lastQuery, language: _lastLanguage);
  }

  Future<void> _executeSearch({
    required String query,
    required String language,
  }) async {
    emit(SearchLoading(query));
    try {
      final NewsPage result = await _searchArticles(
        query: query,
        language: language,
        page: 1,
        pageSize: _pageSize,
      );
      if (isClosed || query != _lastQuery) return;
      if (result.articles.isEmpty) {
        emit(SearchEmpty(query));
      } else {
        emit(
          SearchLoaded(
            query: query,
            articles: result.articles,
            totalResults: result.totalResults,
            page: 1,
            hasMore: result.hasMore,
          ),
        );
      }
    } on AppFailure catch (e) {
      if (isClosed || query != _lastQuery) return;
      emit(SearchError(query: query, message: e.message));
    } catch (_) {
      if (isClosed || query != _lastQuery) return;
      emit(SearchError(query: query, message: 'Failed to search articles.'));
    }
  }

  Future<void> loadMore() async {
    final SearchState current = state;
    if (current is! SearchLoaded ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    emit(current.copyWith(isLoadingMore: true));
    final int nextPage = current.page + 1;

    try {
      final NewsPage result = await _searchArticles(
        query: current.query,
        language: _lastLanguage,
        page: nextPage,
        pageSize: _pageSize,
      );
      if (isClosed || current.query != _lastQuery) return;
      emit(
        current.copyWith(
          articles: [...current.articles, ...result.articles],
          page: nextPage,
          hasMore: result.hasMore && result.articles.isNotEmpty,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(current.copyWith(isLoadingMore: false));
    }
  }
}
