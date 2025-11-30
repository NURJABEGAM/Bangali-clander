class Location {
  final double latitude;
  final double longitude;
  final String city;
  final String country;
  final String region;
  final String timezone;

  const Location({
    required this.latitude,
    required this.longitude,
    required this.city,
    required this.country,
    required this.region,
    required this.timezone,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Location &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          city == other.city &&
          country == other.country &&
          region == other.region &&
          timezone == other.timezone;

  @override
  int get hashCode =>
      latitude.hashCode ^
      longitude.hashCode ^
      city.hashCode ^
      country.hashCode ^
      region.hashCode ^
      timezone.hashCode;

  Location copyWith({
    double? latitude,
    double? longitude,
    String? city,
    String? country,
    String? region,
    String? timezone,
  }) {
    return Location(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      city: city ?? this.city,
      country: country ?? this.country,
      region: region ?? this.region,
      timezone: timezone ?? this.timezone,
    );
  }
}