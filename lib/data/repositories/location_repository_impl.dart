import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../../domain/entities/location.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/local_storage.dart';

class LocationRepositoryImpl implements LocationRepository {
  @override
  Future<Location> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low,
    );

    return await getLocationFromCoordinates(
      position.latitude,
      position.longitude,
    );
  }

  @override
  Future<Location> getLocationFromCoordinates(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      final placemark = placemarks.first;

      final region = _determineRegion(placemark);
      
      return Location(
        latitude: lat,
        longitude: lng,
        city: placemark.locality ?? 'Unknown',
        country: placemark.country ?? 'Unknown',
        region: region,
        timezone: DateTime.now().timeZoneName,
      );
    } catch (e) {
      return Location(
        latitude: lat,
        longitude: lng,
        city: 'Unknown',
        country: 'Unknown',
        region: 'kolkata',
        timezone: DateTime.now().timeZoneName,
      );
    }
  }

  @override
  Future<List<Location>> searchLocations(String query) async {
    try {
      final locations = await locationFromAddress(query);
      
      return await Future.wait(
        locations.map((location) async {
          final placemarks = await placemarkFromCoordinates(
            location.latitude,
            location.longitude,
          );
          final placemark = placemarks.first;
          
          return Location(
            latitude: location.latitude,
            longitude: location.longitude,
            city: placemark.locality ?? query,
            country: placemark.country ?? 'Unknown',
            region: _determineRegion(placemark),
            timezone: DateTime.now().timeZoneName,
          );
        }),
      );
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveLocation(Location location) async {
    final locationModel = LocationModel.fromEntity(location);
    await LocalStorage.saveLocation(locationModel);
  }

  @override
  Future<List<Location>> getSavedLocations() async {
    final locationModels = await LocalStorage.getSavedLocations();
    return locationModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> deleteLocation(String locationId) async {
    // Implementation would depend on how you want to identify locations
    // For now, this is a placeholder
  }

  String _determineRegion(Placemark placemark) {
    final country = placemark.country?.toLowerCase() ?? '';
    final administrativeArea = placemark.administrativeArea?.toLowerCase() ?? '';
    final locality = placemark.locality?.toLowerCase() ?? '';

    if (country.contains('bangladesh')) {
      if (locality.contains('dhaka') || administrativeArea.contains('dhaka')) {
        return 'dhaka';
      } else if (locality.contains('sylhet') || administrativeArea.contains('sylhet')) {
        return 'sylhet';
      }
      return 'dhaka';
    } else if (country.contains('india')) {
      if (locality.contains('kolkata') || administrativeArea.contains('west bengal')) {
        return 'kolkata';
      }
    }
    
    return 'kolkata'; // Default region
  }
}