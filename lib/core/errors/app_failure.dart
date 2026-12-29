/// Domain-safe exception representing a failed data operation.
class AppFailure implements Exception {
  final String message;
  final bool isMissingApiKey;
  final int? statusCode;

  const AppFailure(
    this.message, {
    this.isMissingApiKey = false,
    this.statusCode,
  });

  @override
  String toString() => message;
}
