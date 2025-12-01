import '../entities/calendar_day.dart';
import '../repositories/calendar_repository.dart';

class GetCalendarDayUseCase {
  final CalendarRepository _repository;

  GetCalendarDayUseCase(this._repository);

  Future<CalendarDay> call(DateTime date, String region) async {
    return await _repository.getCalendarDay(date, region);
  }
}