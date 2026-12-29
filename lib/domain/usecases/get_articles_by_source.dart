import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/repositories/news_repository.dart';

/// Use case for loading paginated articles published by a specific source.
class GetArticlesBySourceUseCase {
  final NewsRepository _repository;

  const GetArticlesBySourceUseCase(this._repository);

  Future<NewsPage> call({
    required String sourceId,
    required String language,
    int page = 1,
    int pageSize = 20,
  }) {
    return _repository.getArticlesBySource(
      sourceId: sourceId,
      language: language,
      page: page,
      pageSize: pageSize,
    );
  }
}
