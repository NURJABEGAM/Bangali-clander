import '../entities/calendar_day.dart';

abstract class CalendarRepository {
  Future<CalendarDay> getCalendarDay(DateTime date, String region);
  Future<List<CalendarDay>> getCalendarMonth(int year, int month, String region);
  Future<List<CalendarDay>> getCalendarYear(int year, String region);
  Future<List<CalendarDay>> searchFestivals(String query, String region);
  Future<void> cacheCalendarData(List<CalendarDay> days);
  Future<bool> isDataCachedForMonth(int year, int month);
  Future<void> clearCache();
}