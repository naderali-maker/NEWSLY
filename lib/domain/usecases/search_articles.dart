import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/repositories/news_repository.dart';

/// Use case for searching paginated news articles by keyword.
class SearchArticlesUseCase {
  final NewsRepository _repository;

  const SearchArticlesUseCase(this._repository);

  Future<NewsPage> call({
    required String query,
    required String language,
    int page = 1,
    int pageSize = 20,
  }) {
    return _repository.searchArticles(
      query: query,
      language: language,
      page: page,
      pageSize: pageSize,
    );
  }
}
