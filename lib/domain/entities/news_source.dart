import 'package:equatable/equatable.dart';

/// Core domain entity representing a news source/publisher.
class NewsSource extends Equatable {
  final String? id;
  final String name;
  final String? description;
  final String? url;
  final String? category;
  final String? language;
  final String? country;

  const NewsSource({
    this.id,
    required this.name,
    this.description,
    this.url,
    this.category,
    this.language,
    this.country,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        url,
        category,
        language,
        country,
      ];
}
