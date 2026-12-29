import 'package:newsly/domain/entities/article.dart';

/// Data model for NewsAPI articles, extending the domain [Article] entity.
class NewsModel extends Article {
  const NewsModel({
    super.sourceId,
    required super.sourceName,
    super.author,
    required super.title,
    super.description,
    required super.url,
    super.imageUrl,
    super.publishedAt,
    super.content,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'] as Map<String, dynamic>?;
    final rawImage = json['urlToImage'];
    final String? normalizedImage = (rawImage is String &&
            rawImage.trim().isNotEmpty &&
            (rawImage.trim().startsWith('http://') ||
                rawImage.trim().startsWith('https://')))
        ? rawImage.trim()
        : null;
    final rawDate = json['publishedAt'];

    return NewsModel(
      sourceId: source?['id'] as String?,
      sourceName: source?['name'] as String? ?? 'Unknown',
      author: (json['author'] is String &&
              (json['author'] as String).trim().isNotEmpty)
          ? (json['author'] as String).trim()
          : null,
      title: json['title'] as String? ?? 'No title',
      description: json['description'] as String?,
      url: json['url'] as String? ?? '',
      imageUrl: normalizedImage,
      publishedAt: rawDate is String ? DateTime.tryParse(rawDate) : null,
      content: json['content'] as String?,
    );
  }
}
