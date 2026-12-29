import 'package:newsly/domain/entities/news_source.dart';
import 'package:newsly/domain/repositories/news_repository.dart';

/// Use case for loading available news sources for a category and language.
class GetSourcesUseCase {
  final NewsRepository _repository;

  const GetSourcesUseCase(this._repository);

  Future<List<NewsSource>> call({
    required String category,
    required String language,
  }) {
    return _repository.getSources(
      category: category,
      language: language,
    );
  }
}
