import 'package:isar/isar.dart';
import '../../domain/entities/calendar_day.dart';

part 'calendar_day_model.g.dart';

@Collection()
class CalendarDayModel {
  Id id = Isar.autoIncrement;
  
  late DateTime date;
  late String bengaliDate;
  late String bengaliMonth;
  late String bengaliYear;
  late String weekday;
  late String tithi;
  late String nakshatra;
  late String yoga;
  late String karana;
  late String sunrise;
  late String sunset;
  late List<String> festivals;
  late List<String> regionalFestivals;
  late Map<String, dynamic> shubhMuhurat;
  late bool isHoliday;
  String? specialEvent;
  String? moonPhase;

  CalendarDayModel();

  CalendarDayModel.fromEntity(CalendarDay entity)
      : date = entity.date,
        bengaliDate = entity.bengaliDate,
        bengaliMonth = entity.bengaliMonth,
        bengaliYear = entity.bengaliYear,
        weekday = entity.weekday,
        tithi = entity.tithi,
        nakshatra = entity.nakshatra,
        yoga = entity.yoga,
        karana = entity.karana,
        sunrise = entity.sunrise,
        sunset = entity.sunset,
        festivals = entity.festivals,
        regionalFestivals = entity.regionalFestivals,
        shubhMuhurat = entity.shubhMuhurat,
        isHoliday = entity.isHoliday,
        specialEvent = entity.specialEvent,
        moonPhase = entity.moonPhase;

  CalendarDay toEntity() {
    return CalendarDay(
      date: date,
      bengaliDate: bengaliDate,
      bengaliMonth: bengaliMonth,
      bengaliYear: bengaliYear,
      weekday: weekday,
      tithi: tithi,
      nakshatra: nakshatra,
      yoga: yoga,
      karana: karana,
      sunrise: sunrise,
      sunset: sunset,
      festivals: festivals,
      regionalFestivals: regionalFestivals,
      shubhMuhurat: shubhMuhurat,
      isHoliday: isHoliday,
      specialEvent: specialEvent,
      moonPhase: moonPhase,
    );
  }
}