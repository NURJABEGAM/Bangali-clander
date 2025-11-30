class AIResponse {
  final String query;
  final String response;
  final bool isAuspicious;
  final List<String> recommendations;
  final DateTime timestamp;
  final String language;

  const AIResponse({
    required this.query,
    required this.response,
    required this.isAuspicious,
    required this.recommendations,
    required this.timestamp,
    required this.language,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AIResponse &&
          runtimeType == other.runtimeType &&
          query == other.query &&
          response == other.response &&
          isAuspicious == other.isAuspicious &&
          recommendations == other.recommendations &&
          timestamp == other.timestamp &&
          language == other.language;

  @override
  int get hashCode =>
      query.hashCode ^
      response.hashCode ^
      isAuspicious.hashCode ^
      recommendations.hashCode ^
      timestamp.hashCode ^
      language.hashCode;
}