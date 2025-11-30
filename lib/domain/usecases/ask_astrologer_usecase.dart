import '../entities/ai_response.dart';
import '../repositories/ai_repository.dart';

class AskAstrologerUseCase {
  final AIRepository _repository;

  AskAstrologerUseCase(this._repository);

  Future<AIResponse> call(String query, String language) async {
    return await _repository.askAstrologer(query, language);
  }
}