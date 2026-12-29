import 'package:equatable/equatable.dart';
import 'package:newsly/domain/entities/article.dart';

/// Paginated list of [Article] entities returned by the domain repository.
class NewsPage extends Equatable {
  final List<Article> articles;
  final int totalResults;
  final int page;
  final int pageSize;

  const NewsPage({
    required this.articles,
    required this.totalResults,
    required this.page,
    required this.pageSize,
  });

  bool get hasMore => page * pageSize < totalResults;

  @override
  List<Object?> get props => [articles, totalResults, page, pageSize];
}
