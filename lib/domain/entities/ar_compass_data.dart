class ARCompassData {
  final double heading;
  final double pitch;
  final double roll;
  final double qiblaAngle;
  final double? pujaDirection;
  final bool isFacingQibla;
  final bool isFacingPuja;
  final String cardinalDirection;

  const ARCompassData({
    required this.heading,
    required this.pitch,
    required this.roll,
    required this.qiblaAngle,
    this.pujaDirection,
    required this.isFacingQibla,
    required this.isFacingPuja,
    required this.cardinalDirection,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ARCompassData &&
          runtimeType == other.runtimeType &&
          heading == other.heading &&
          pitch == other.pitch &&
          roll == other.roll &&
          qiblaAngle == other.qiblaAngle &&
          pujaDirection == other.pujaDirection &&
          isFacingQibla == other.isFacingQibla &&
          isFacingPuja == other.isFacingPuja &&
          cardinalDirection == other.cardinalDirection;

  @override
  int get hashCode =>
      heading.hashCode ^
      pitch.hashCode ^
      roll.hashCode ^
      qiblaAngle.hashCode ^
      pujaDirection.hashCode ^
      isFacingQibla.hashCode ^
      isFacingPuja.hashCode ^
      cardinalDirection.hashCode;
}