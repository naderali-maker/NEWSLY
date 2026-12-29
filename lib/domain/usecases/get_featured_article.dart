import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/repositories/news_repository.dart';

/// Use case for loading the featured article shown on the Home Screen.
class GetFeaturedArticleUseCase {
  final NewsRepository _repository;

  const GetFeaturedArticleUseCase(this._repository);

  Future<Article?> call({
    String category = 'technology',
    String country = 'us',
  }) {
    return _repository.getFeaturedArticle(
      category: category,
      country: country,
    );
  }
}
