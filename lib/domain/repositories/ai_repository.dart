import '../entities/ai_response.dart';

abstract class AIRepository {
  Future<AIResponse> askAstrologer(String query, String language);
  Future<AIResponse> checkAuspiciousTiming(String activity, DateTime dateTime, String location);
  Future<AIResponse> getPersonalizedRecommendations(String profile);
  Future<bool> isOnline();
  Future<void> cacheResponse(AIResponse response);
  Future<List<AIResponse>> getCachedResponses();
}