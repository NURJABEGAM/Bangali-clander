import '../entities/location.dart';
import '../repositories/location_repository.dart';

class GetCurrentLocationUseCase {
  final LocationRepository _repository;

  GetCurrentLocationUseCase(this._repository);

  Future<Location> call() async {
    return await _repository.getCurrentLocation();
  }
}