class CalendarDay {
  final DateTime date;
  final String bengaliDate;
  final String bengaliMonth;
  final String bengaliYear;
  final String weekday;
  final String tithi;
  final String nakshatra;
  final String yoga;
  final String karana;
  final String sunrise;
  final String sunset;
  final List<String> festivals;
  final List<String> regionalFestivals;
  final Map<String, dynamic> shubhMuhurat;
  final bool isHoliday;
  final String? specialEvent;
  final String? moonPhase;

  const CalendarDay({
    required this.date,
    required this.bengaliDate,
    required this.bengaliMonth,
    required this.bengaliYear,
    required this.weekday,
    required this.tithi,
    required this.nakshatra,
    required this.yoga,
    required this.karana,
    required this.sunrise,
    required this.sunset,
    required this.festivals,
    required this.regionalFestivals,
    required this.shubhMuhurat,
    required this.isHoliday,
    this.specialEvent,
    this.moonPhase,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalendarDay &&
          runtimeType == other.runtimeType &&
          date == other.date &&
          bengaliDate == other.bengaliDate &&
          bengaliMonth == other.bengaliMonth &&
          bengaliYear == other.bengaliYear &&
          weekday == other.weekday &&
          tithi == other.tithi &&
          nakshatra == other.nakshatra &&
          yoga == other.yoga &&
          karana == other.karana &&
          sunrise == other.sunrise &&
          sunset == other.sunset &&
          festivals == other.festivals &&
          regionalFestivals == other.regionalFestivals &&
          shubhMuhurat == other.shubhMuhurat &&
          isHoliday == other.isHoliday &&
          specialEvent == other.specialEvent &&
          moonPhase == other.moonPhase;

  @override
  int get hashCode =>
      date.hashCode ^
      bengaliDate.hashCode ^
      bengaliMonth.hashCode ^
      bengaliYear.hashCode ^
      weekday.hashCode ^
      tithi.hashCode ^
      nakshatra.hashCode ^
      yoga.hashCode ^
      karana.hashCode ^
      sunrise.hashCode ^
      sunset.hashCode ^
      festivals.hashCode ^
      regionalFestivals.hashCode ^
      shubhMuhurat.hashCode ^
      isHoliday.hashCode ^
      specialEvent.hashCode ^
      moonPhase.hashCode;

  CalendarDay copyWith({
    DateTime? date,
    String? bengaliDate,
    String? bengaliMonth,
    String? bengaliYear,
    String? weekday,
    String? tithi,
    String? nakshatra,
    String? yoga,
    String? karana,
    String? sunrise,
    String? sunset,
    List<String>? festivals,
    List<String>? regionalFestivals,
    Map<String, dynamic>? shubhMuhurat,
    bool? isHoliday,
    String? specialEvent,
    String? moonPhase,
  }) {
    return CalendarDay(
      date: date ?? this.date,
      bengaliDate: bengaliDate ?? this.bengaliDate,
      bengaliMonth: bengaliMonth ?? this.bengaliMonth,
      bengaliYear: bengaliYear ?? this.bengaliYear,
      weekday: weekday ?? this.weekday,
      tithi: tithi ?? this.tithi,
      nakshatra: nakshatra ?? this.nakshatra,
      yoga: yoga ?? this.yoga,
      karana: karana ?? this.karana,
      sunrise: sunrise ?? this.sunrise,
      sunset: sunset ?? this.sunset,
      festivals: festivals ?? this.festivals,
      regionalFestivals: regionalFestivals ?? this.regionalFestivals,
      shubhMuhurat: shubhMuhurat ?? this.shubhMuhurat,
      isHoliday: isHoliday ?? this.isHoliday,
      specialEvent: specialEvent ?? this.specialEvent,
      moonPhase: moonPhase ?? this.moonPhase,
    );
  }
}