import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/domain/entities/news_page.dart';
import 'package:newsly/domain/entities/news_source.dart';

/// Domain contract for fetching news sources, articles, headlines, and search results.
abstract class NewsRepository {
  bool get hasApiKey;

  Future<List<NewsSource>> getSources({
    required String category,
    required String language,
  });

  Future<NewsPage> getArticlesBySource({
    required String sourceId,
    required String language,
    int page = 1,
    int pageSize = 20,
  });

  Future<NewsPage> searchArticles({
    required String query,
    required String language,
    int page = 1,
    int pageSize = 20,
  });

  Future<Article?> getFeaturedArticle({
    String category = 'technology',
    String country = 'us',
  });
}
