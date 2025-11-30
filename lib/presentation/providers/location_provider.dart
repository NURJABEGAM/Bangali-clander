import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/location_repository_impl.dart';
import '../domain/repositories/location_repository.dart';
import '../domain/usecases/get_current_location_usecase.dart';
import '../domain/entities/location.dart';
import '../core/constants/app_constants.dart';

// Repository Provider
final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl();
});

// Use Case Provider
final getCurrentLocationUseCaseProvider = Provider<GetCurrentLocationUseCase>((ref) {
  final repository = ref.read(locationRepositoryProvider);
  return GetCurrentLocationUseCase(repository);
});

// Location State Provider
final locationStateProvider = StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  final useCase = ref.read(getCurrentLocationUseCaseProvider);
  return LocationNotifier(useCase);
});

class LocationNotifier extends StateNotifier<LocationState> {
  final GetCurrentLocationUseCase _useCase;

  LocationNotifier(this._useCase) : super(const LocationState.initial());

  Future<void> getCurrentLocation() async {
    state = const LocationState.loading();
    
    try {
      final location = await _useCase();
      state = LocationState.loaded(location);
    } catch (e) {
      state = LocationState.error(e.toString());
    }
  }

  void setRegion(String region) {
    if (state is LocationStateLoaded) {
      final currentLocation = (state as LocationStateLoaded).location;
      final updatedLocation = currentLocation.copyWith(region: region);
      state = LocationState.loaded(updatedLocation);
    }
  }
}

// Location State
class LocationState {
  const LocationState._();

  const LocationState.initial() : this._();
  const LocationState.loading() : this._();
  const LocationState.loaded(Location location) : this._(), _location = location;
  const LocationState.error(String message) : this._(), _errorMessage = message;

  final Location? _location;
  final String? _errorMessage;

  bool get isLoading => this is LocationStateLoading;
  bool get isLoaded => this is LocationStateLoaded;
  bool get hasError => this is LocationStateError;

  Location? get location => _location;
  String? get errorMessage => _errorMessage;
}

// Extension for type checking
extension LocationStateX on LocationState {
  LocationStateLoading get asLoading => this as LocationStateLoading;
  LocationStateLoaded get asLoaded => this as LocationStateLoaded;
  LocationStateError get asError => this as LocationStateError;
}

class LocationStateLoading extends LocationState {
  const LocationStateLoading() : super.loading();
}

class LocationStateLoaded extends LocationState {
  const LocationStateLoaded(Location location) : super.loaded(location);
}

class LocationStateError extends LocationState {
  const LocationStateError(String message) : super.error(message);
}