import 'package:isar/isar.dart';
import '../models/calendar_day_model.dart';
import '../../domain/entities/calendar_day.dart';

class LocalCalendarDataSource {
  final Isar _isar;

  LocalCalendarDataSource(this._isar);

  Future<void> cacheCalendarDay(CalendarDayModel calendarDay) async {
    await _isar.writeTxn(() async {
      await _isar.calendarDayModels.put(calendarDay);
    });
  }

  Future<void> cacheCalendarDays(List<CalendarDayModel> calendarDays) async {
    await _isar.writeTxn(() async {
      await _isar.calendarDayModels.putAll(calendarDays);
    });
  }

  Future<CalendarDayModel?> getCalendarDay(DateTime date) async {
    return await _isar.calendarDayModels
        .where()
        .dateEqualTo(date)
        .findFirst();
  }

  Future<List<CalendarDayModel>> getCalendarDaysInRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    return await _isar.calendarDayModels
        .where()
        .dateBetween(startDate, endDate)
        .findAll();
  }

  Future<List<CalendarDayModel>> getCalendarDaysForMonth(int year, int month) async {
    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0);
    
    return await getCalendarDaysInRange(startDate, endDate);
  }

  Future<List<CalendarDayModel>> searchFestivals(String query) async {
    return await _isar.calendarDayModels
        .where()
        .anyOfFestivals((f) => f.contains(query, caseSensitive: false))
        .or()
        .anyOfRegionalFestivals((f) => f.contains(query, caseSensitive: false))
        .or()
        .specialEventContains(query, caseSensitive: false)
        .findAll();
  }

  Future<void> deleteOldCalendarData(DateTime beforeDate) async {
    await _isar.writeTxn(() async {
      await _isar.calendarDayModels
          .where()
          .dateLessThan(beforeDate)
          .deleteAll();
    });
  }

  Future<int> getCachedDataCount() async {
    return await _isar.calendarDayModels.count();
  }

  Future<void> clearAllCache() async {
    await _isar.writeTxn(() async {
      await _isar.calendarDayModels.clear();
    });
  }
}