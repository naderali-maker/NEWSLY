import 'package:equatable/equatable.dart';

/// Core domain entity representing a news article.
class Article extends Equatable {
  final String? sourceId;
  final String sourceName;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? imageUrl;
  final DateTime? publishedAt;
  final String? content;

  const Article({
    this.sourceId,
    required this.sourceName,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.imageUrl,
    this.publishedAt,
    this.content,
  });

  @override
  List<Object?> get props => [
        sourceId,
        sourceName,
        author,
        title,
        description,
        url,
        imageUrl,
        publishedAt,
        content,
      ];
}
