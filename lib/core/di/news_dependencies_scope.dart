import 'package:flutter/material.dart';
import 'package:newsly/domain/usecases/get_articles_by_source.dart';
import 'package:newsly/domain/usecases/get_featured_article.dart';
import 'package:newsly/domain/usecases/get_sources.dart';
import 'package:newsly/domain/usecases/search_articles.dart';

/// Inherited scope exposing domain use cases to Presentation widgets & Cubits.
class NewsDependenciesScope extends InheritedWidget {
  final GetFeaturedArticleUseCase getFeaturedArticle;
  final GetSourcesUseCase getSources;
  final GetArticlesBySourceUseCase getArticlesBySource;
  final SearchArticlesUseCase searchArticles;

  const NewsDependenciesScope({
    super.key,
    required this.getFeaturedArticle,
    required this.getSources,
    required this.getArticlesBySource,
    required this.searchArticles,
    required super.child,
  });

  static NewsDependenciesScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<NewsDependenciesScope>();
  }

  static NewsDependenciesScope of(BuildContext context) {
    final NewsDependenciesScope? scope = maybeOf(context);
    assert(scope != null, 'No NewsDependenciesScope found in context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(NewsDependenciesScope oldWidget) {
    return getFeaturedArticle != oldWidget.getFeaturedArticle ||
        getSources != oldWidget.getSources ||
        getArticlesBySource != oldWidget.getArticlesBySource ||
        searchArticles != oldWidget.searchArticles;
  }
}
