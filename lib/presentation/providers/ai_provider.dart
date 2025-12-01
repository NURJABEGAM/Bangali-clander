import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/ai_response.dart';
import '../../domain/repositories/ai_repository.dart';
import '../../domain/usecases/ask_astrologer_usecase.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../core/constants/app_constants.dart';

// Mock AI Repository
class MockAIRepository implements AIRepository {
  @override
  Future<AIResponse> askAstrologer(String query, String language) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));
    
    // Mock responses based on common queries
    if (query.toLowerCase().contains('বিবাহ') || query.toLowerCase().contains('marriage')) {
      return AIResponse(
        query: query,
        response: 'আজকের দিনটি বিবাহের জন্য অত্যন্ত শুভ। শুক্ল পক্ষের পঞ্চমী তিথিতে বিবাহ করলে দাম্পত্য জীবন সুখের হয়। রোহিণী নক্ষত্রে বিবাহ করলে সন্তান সুখ লাভ হয়।',
        isAuspicious: true,
        recommendations: ['সকাল ৬টা থেকে ৮টা', 'দুপুর ১২টা থেকে ২টা', 'সন্ধ্যা ৫টা থেকে ৭টা'],
        timestamp: DateTime.now(),
        language: language,
      );
    }
    
    if (query.toLowerCase().contains('ব্যবসা') || query.toLowerCase().contains('business')) {
      return AIResponse(
        query: query,
        response: 'নতুন ব্যবসা শুরু করার জন্য বুধবার শুভ। বুধ গ্রহের উপাসনা করলে ব্যবসায় উন্নতি হয়। শুক্রবার ব্যবসায় লাভবান হওয়া যায়।',
        isAuspicious: true,
        recommendations: ['বুধবার সকাল', 'শুক্রবার দুপুর', 'শনিবার সন্ধ্যা'],
        timestamp: DateTime.now(),
        language: language,
      );
    }
    
    if (query.toLowerCase().contains('যাত্রা') || query.toLowerCase().contains('travel')) {
      return AIResponse(
        query: query,
        response: 'যাত্রার জন্য মঙ্গলবার এবং শুক্রবার শুভ। যাত্রার আগে গণেশের পূজা করলে যাত্রা নিরাপদে সম্পন্ন হয়। পূর্বদিকে যাত্রা করা শুভ।',
        isAuspicious: true,
        recommendations: ['মঙ্গলবার সকাল', 'শুক্রবার দুপুর', 'রবিবার সকাল'],
        timestamp: DateTime.now(),
        language: language,
      );
    }
    
    // Default response
    return AIResponse(
      query: query,
      response: 'আপনার প্রশ্নের উত্তর দেওয়ার জন্য আমি প্রস্তুত। অনুগ্রহ করে আপনার জন্ম তারিখ, সময় এবং স্থান জানিয়ে আবার জিজ্ঞাসা করুন। আমি আপনাকে সঠিক জ্যোতিষীয় পরামর্শ দেব।',
      isAuspicious: false,
      recommendations: ['জন্ম তারিখ প্রদান করুন', 'জন্ম সময় উল্লেখ করুন', 'জন্মস্থান জানান'],
      timestamp: DateTime.now(),
      language: language,
    );
  }

  @override
  Future<AIResponse> checkAuspiciousTiming(String activity, DateTime dateTime, String location) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock auspicious timing check
    final isAuspicious = dateTime.weekday != 4; // Thursday is not auspicious
    
    return AIResponse(
      query: 'Is $activity auspicious on ${dateTime.toDateString()}?',
      response: isAuspicious 
        ? 'হ্যাঁ, ${dateTime.toDateString()} তারিখে $activity করার জন্য অত্যন্ত শুভ সময়।'
        : 'না, ${dateTime.toDateString()} তারিখে $activity করা উচিত নয়। অন্য দিন চেষ্টা করুন।',
      isAuspicious: isAuspicious,
      recommendations: isAuspicious 
        ? ['সকাল ৬টা - ৮টা', 'দুপুর ১২টা - ২টা', 'সন্ধ্যা ৫টা - ৭টা']
        : ['পরের সপ্তাহে চেষ্টা করুন', 'শুভ মুহূর্তের জন্য অপেক্ষা করুন'],
      timestamp: DateTime.now(),
      language: 'bn',
    );
  }

  @override
  Future<AIResponse> getPersonalizedRecommendations(String profile) async {
    await Future.delayed(const Duration(seconds: 1));
    
    return AIResponse(
      query: 'Personalized recommendations for $profile',
      response: 'আপনার জন্ম রাশি অনুযায়ী, আপনার জন্য শুভ রঙ হলো হলুদ এবং সাদা। শুক্রবার আপনার জন্য অত্যন্ত শুভ দিন।',
      isAuspicious: true,
      recommendations: ['হলুদ রঙের পোশাক পরুন', 'শুক্রবার নতুন কাজ শুরু করুন', 'লক্ষ্মী পূজা করুন'],
      timestamp: DateTime.now(),
      language: 'bn',
    );
  }

  @override
  Future<bool> isOnline() async {
    return true;
  }

  @override
  Future<void> cacheResponse(AIResponse response) async {
    // Mock implementation
  }

  @override
  Future<List<AIResponse>> getCachedResponses() async {
    return [];
  }
}

// Repository Provider
final aiRepositoryProvider = Provider<AIRepository>((ref) {
  return MockAIRepository();
});

// Use Case Provider
final askAstrologerUseCaseProvider = Provider<AskAstrologerUseCase>((ref) {
  final repository = ref.read(aiRepositoryProvider);
  return AskAstrologerUseCase(repository);
});

// AI State Provider
final aiProvider = StateNotifierProvider<AINotifier, AIState>((ref) {
  final useCase = ref.read(askAstrologerUseCaseProvider);
  return AINotifier(useCase);
});

class AINotifier extends StateNotifier<AIState> {
  final AskAstrologerUseCase _useCase;

  AINotifier(this._useCase) : super(const AIState.initial());

  Future<void> askAstrologer(String query, {String language = 'bn'}) async {
    state = const AIState.loading();
    
    try {
      final response = await _useCase(query, language);
      state = AIState.loaded(response);
    } catch (e) {
      state = AIState.error(e.toString());
    }
  }

  void clearResponse() {
    state = const AIState.initial();
  }
}

// AI State
class AIState {
  const AIState._();

  const AIState.initial() : this._();
  const AIState.loading() : this._();
  const AIState.loaded(AIResponse response) : this._(), _response = response;
  const AIState.error(String message) : this._(), _errorMessage = message;

  final AIResponse? _response;
  final String? _errorMessage;

  bool get isLoading => this is AIStateLoading;
  bool get isLoaded => this is AIStateLoaded;
  bool get hasError => this is AIStateError;

  AIResponse? get response => _response;
  String? get errorMessage => _errorMessage;
}

// Extension for type checking
extension AIStateX on AIState {
  AIStateLoading get asLoading => this as AIStateLoading;
  AIStateLoaded get asLoaded => this as AIStateLoaded;
  AIStateError get asError => this as AIStateError;
}

class AIStateLoading extends AIState {
  const AIStateLoading() : super.loading();
}

class AIStateLoaded extends AIState {
  const AIStateLoaded(AIResponse response) : super.loaded(response);
}

class AIStateError extends AIState {
  const AIStateError(String message) : super.error(message);
}

// Extension for DateTime
extension DateTimeExtension on DateTime {
  String toDateString() {
    return '$day/$month/$year';
  }
}