import 'package:newsly/domain/entities/news_source.dart';

/// Data model for NewsAPI sources, extending the domain [NewsSource] entity.
class SourceModel extends NewsSource {
  const SourceModel({
    super.id,
    required super.name,
    super.description,
    super.url,
    super.category,
    super.language,
    super.country,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: json['id'] as String?,
      name: json['name'] as String? ?? 'Unknown',
      description: json['description'] as String?,
      url: json['url'] as String?,
      category: json['category'] as String?,
      language: json['language'] as String?,
      country: json['country'] as String?,
    );
  }
}
