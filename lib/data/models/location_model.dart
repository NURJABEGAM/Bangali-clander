import 'package:isar/isar.dart';
import '../../domain/entities/location.dart';

part 'location_model.g.dart';

@Collection()
class LocationModel {
  Id id = Isar.autoIncrement;
  
  late double latitude;
  late double longitude;
  late String city;
  late String country;
  late String region;
  late String timezone;
  late DateTime lastUpdated;
  late bool isCurrentLocation;

  LocationModel();

  LocationModel.fromEntity(Location entity)
      : latitude = entity.latitude,
        longitude = entity.longitude,
        city = entity.city,
        country = entity.country,
        region = entity.region,
        timezone = entity.timezone,
        lastUpdated = DateTime.now(),
        isCurrentLocation = true;

  LocationModel toEntity() {
    return Location(
      latitude: latitude,
      longitude: longitude,
      city: city,
      country: country,
      region: region,
      timezone: timezone,
    );
  }
}