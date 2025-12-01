import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/calendar_day.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../../domain/usecases/get_calendar_day_usecase.dart';
import '../../core/constants/app_constants.dart';

// Mock Calendar Repository for demonstration
class MockCalendarRepository implements CalendarRepository {
  @override
  Future<CalendarDay> getCalendarDay(DateTime date, String region) async {
    // Mock implementation - in real app, this would fetch from API or calculate
    final bengaliDate = _convertToBengaliDate(date);
    final festivals = _getFestivalsForDate(date, region);
    
    return CalendarDay(
      date: date,
      bengaliDate: bengaliDate['day']!,
      bengaliMonth: bengaliDate['month']!,
      bengaliYear: bengaliDate['year']!,
      weekday: AppConstants.bengaliWeekdays[date.weekday % 7],
      tithi: _getTithi(date),
      nakshatra: _getNakshatra(date),
      yoga: _getYoga(date),
      karana: _getKarana(date),
      sunrise: '৬:০০',
      sunset: '৬:০০',
      festivals: festivals,
      regionalFestivals: _getRegionalFestivals(date, region),
      shubhMuhurat: _getShubhMuhurat(date),
      isHoliday: festivals.isNotEmpty,
      moonPhase: _getMoonPhase(date),
    );
  }

  @override
  Future<List<CalendarDay>> getCalendarMonth(int year, int month, String region) async {
    final List<CalendarDay> days = [];
    final firstDay = DateTime(year, month, 1);
    final lastDay = DateTime(year, month + 1, 0);
    
    for (int i = 0; i < lastDay.day; i++) {
      final date = DateTime(year, month, i + 1);
      days.add(await getCalendarDay(date, region));
    }
    
    return days;
  }

  @override
  Future<List<CalendarDay>> getCalendarYear(int year, String region) async {
    final List<CalendarDay> days = [];
    for (int month = 1; month <= 12; month++) {
      final monthDays = await getCalendarMonth(year, month, region);
      days.addAll(monthDays);
    }
    return days;
  }

  @override
  Future<List<CalendarDay>> searchFestivals(String query, String region) async {
    // Mock implementation
    return [];
  }

  @override
  Future<void> cacheCalendarData(List<CalendarDay> days) async {
    // Mock implementation
  }

  @override
  Future<bool> isDataCachedForMonth(int year, int month) async {
    return false;
  }

  @override
  Future<void> clearCache() async {
    // Mock implementation
  }

  // Helper methods for mock data
  Map<String, String> _convertToBengaliDate(DateTime date) {
    // Simplified conversion - in real app, use proper Bengali calendar calculation
    final bengaliMonths = AppConstants.bengaliMonths;
    final monthIndex = (date.month - 1) % 12;
    final year = date.year - 593; // Approximate conversion
    
    return {
      'day': date.day.toString(),
      'month': bengaliMonths[monthIndex],
      'year': year.toString(),
    };
  }

  List<String> _getFestivalsForDate(DateTime date, String region) {
    final festivals = <String>[];
    
    // Mock festival data
    if (date.month == 10 && date.day >= 15 && date.day <= 25) {
      festivals.add('দুর্গা পূজা');
    }
    if (date.month == 11 && date.day >= 1 && date.day <= 5) {
      festivals.add('কালী পূজা');
    }
    if (date.month == 1 && date.day == 14) {
      festivals.add('মকর সংক্রান্তি');
    }
    
    return festivals;
  }

  List<String> _getRegionalFestivals(DateTime date, String region) {
    final regionalFestivals = AppConstants.regionalFestivals[region] ?? [];
    return regionalFestivals.where((festival) {
      // Simple matching logic - in real app, would be more sophisticated
      return date.month >= 10 && date.month <= 11;
    }).toList();
  }

  String _getTithi(DateTime date) {
    // Mock tithi calculation
    final tithiIndex = date.day % 30;
    return tithiIndex < 15 ? 'শুক্ল পক্ষ' : 'কৃষ্ণ পক্ষ';
  }

  String _getNakshatra(DateTime date) {
    // Mock nakshatra calculation
    final nakshatraIndex = date.day % AppConstants.nakshatras.length;
    return AppConstants.nakshatras[nakshatraIndex];
  }

  String _getYoga(DateTime date) {
    // Mock yoga calculation
    final yogaIndex = date.day % AppConstants.yogas.length;
    return AppConstants.yogas[yogaIndex];
  }

  String _getKarana(DateTime date) {
    // Mock karana calculation
    final karanaIndex = date.day % AppConstants.karanas.length;
    return AppConstants.karanas[karanaIndex];
  }

  Map<String, dynamic> _getShubhMuhurat(DateTime date) {
    return {
      'morning': '৬:০০ - ৮:০০',
      'afternoon': '১২:০০ - ২:০০',
      'evening': '৫:০০ - ৭:০০',
    };
  }

  String _getMoonPhase(DateTime date) {
    // Mock moon phase calculation
    final phases = ['নতুন চাঁদ', 'ক্ষয়মান চাঁদ', 'পূর্ণিমা', 'বর্ধমান চাঁদ'];
    return phases[date.day % phases.length];
  }
}

// Repository Provider
final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return MockCalendarRepository();
});

// Use Case Provider
final getCalendarDayUseCaseProvider = Provider<GetCalendarDayUseCase>((ref) {
  final repository = ref.read(calendarRepositoryProvider);
  return GetCalendarDayUseCase(repository);
});

// Calendar State Provider
final calendarProvider = StateNotifierProvider<CalendarNotifier, CalendarState>((ref) {
  final useCase = ref.read(getCalendarDayUseCaseProvider);
  return CalendarNotifier(useCase);
});

class CalendarNotifier extends StateNotifier<CalendarState> {
  final GetCalendarDayUseCase _useCase;

  CalendarNotifier(this._useCase) : super(const CalendarState.initial());

  Future<void> loadCalendarDay(DateTime date, String region) async {
    state = const CalendarState.loading();
    
    try {
      final calendarDay = await _useCase(date, region);
      state = CalendarState.loaded(calendarDay);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }

  Future<void> loadCalendarMonth(int year, int month, String region) async {
    state = const CalendarState.loading();
    
    try {
      final repository = _useCase.repository as CalendarRepository;
      final calendarDays = await repository.getCalendarMonth(year, month, region);
      state = CalendarState.monthLoaded(calendarDays);
    } catch (e) {
      state = CalendarState.error(e.toString());
    }
  }
}

// Calendar State
class CalendarState {
  const CalendarState._();

  const CalendarState.initial() : this._();
  const CalendarState.loading() : this._();
  const CalendarState.loaded(CalendarDay calendarDay) : this._(), _calendarDay = calendarDay;
  const CalendarState.monthLoaded(List<CalendarDay> calendarDays) : this._(), _calendarDays = calendarDays;
  const CalendarState.error(String message) : this._(), _errorMessage = message;

  final CalendarDay? _calendarDay;
  final List<CalendarDay>? _calendarDays;
  final String? _errorMessage;

  bool get isLoading => this is CalendarStateLoading;
  bool get isLoaded => this is CalendarStateLoaded;
  bool get isMonthLoaded => this is CalendarStateMonthLoaded;
  bool get hasError => this is CalendarStateError;

  CalendarDay? get calendarDay => _calendarDay;
  List<CalendarDay>? get calendarDays => _calendarDays;
  String? get errorMessage => _errorMessage;
}

// Extension for type checking
extension CalendarStateX on CalendarState {
  CalendarStateLoading get asLoading => this as CalendarStateLoading;
  CalendarStateLoaded get asLoaded => this as CalendarStateLoaded;
  CalendarStateMonthLoaded get asMonthLoaded => this as CalendarStateMonthLoaded;
  CalendarStateError get asError => this as CalendarStateError;
}

class CalendarStateLoading extends CalendarState {
  const CalendarStateLoading() : super.loading();
}

class CalendarStateLoaded extends CalendarState {
  const CalendarStateLoaded(CalendarDay calendarDay) : super.loaded(calendarDay);
}

class CalendarStateMonthLoaded extends CalendarState {
  const CalendarStateMonthLoaded(List<CalendarDay> calendarDays) : super.monthLoaded(calendarDays);
}

class CalendarStateError extends CalendarState {
  const CalendarStateError(String message) : super.error(message);
}