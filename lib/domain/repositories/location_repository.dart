import '../entities/location.dart';

abstract class LocationRepository {
  Future<Location> getCurrentLocation();
  Future<Location> getLocationFromCoordinates(double lat, double lng);
  Future<List<Location>> searchLocations(String query);
  Future<void> saveLocation(Location location);
  Future<List<Location>> getSavedLocations();
  Future<void> deleteLocation(String locationId);
}