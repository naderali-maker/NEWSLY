/// Runtime configuration for external APIs.
///
/// Supply the NewsAPI key via `--dart-define=NEWS_API_KEY=your_key`.
class ApiConfig {
  static const String newsApiKey = String.fromEnvironment('NEWS_API_KEY');

  static bool get hasNewsApiKey => newsApiKey.trim().isNotEmpty;
}
