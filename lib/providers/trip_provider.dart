import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/trip_plan.dart';
import '../services/storage_service.dart';
import '../services/trip_calculator.dart';

// Provider for current trip plan being viewed/created
final currentTripProvider = StateProvider<TripPlan?>((ref) => null);

// Provider for all saved trips
final savedTripsProvider =
    StateNotifierProvider<SavedTripsNotifier, List<TripPlan>>((ref) {
  return SavedTripsNotifier();
});

class SavedTripsNotifier extends StateNotifier<List<TripPlan>> {
  SavedTripsNotifier() : super([]) {
    loadTrips();
  }

  /// Load all trips from storage
  void loadTrips() {
    state = StorageService.getAllTripPlans();
  }

  /// Add a new trip
  Future<void> addTrip(TripPlan trip) async {
    await StorageService.saveTripPlan(trip);
    loadTrips();
  }

  /// Delete a trip
  Future<void> deleteTrip(String id) async {
    await StorageService.deleteTripPlan(id);
    loadTrips();
  }

  /// Delete all trips
  Future<void> deleteAllTrips() async {
    await StorageService.deleteAllTripPlans();
    loadTrips();
  }

  /// Get trip count
  int get tripCount => state.length;
}

// Provider for form state
final formProvider = StateNotifierProvider<FormNotifier, FormState>((ref) {
  return FormNotifier();
});

class FormState {
  final String startLocation;
  final String destination;
  final String? vehicleModel;
  final String? vehicleType;
  final double operationalRange;
  final double currentBatteryCharge;

  FormState({
    this.startLocation = '',
    this.destination = '',
    this.vehicleModel,
    this.vehicleType,
    this.operationalRange = 100.0,
    this.currentBatteryCharge = 80.0,
  });

  FormState copyWith({
    String? startLocation,
    String? destination,
    String? vehicleModel,
    String? vehicleType,
    double? operationalRange,
    double? currentBatteryCharge,
  }) {
    return FormState(
      startLocation: startLocation ?? this.startLocation,
      destination: destination ?? this.destination,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehicleType: vehicleType ?? this.vehicleType,
      operationalRange: operationalRange ?? this.operationalRange,
      currentBatteryCharge: currentBatteryCharge ?? this.currentBatteryCharge,
    );
  }

  bool get isValid {
    return startLocation.trim().isNotEmpty &&
        destination.trim().isNotEmpty &&
        vehicleModel != null &&
        vehicleType != null &&
        operationalRange > 0 &&
        currentBatteryCharge >= 0 &&
        currentBatteryCharge <= 100;
  }
}

class FormNotifier extends StateNotifier<FormState> {
  FormNotifier() : super(FormState());

  void updateStartLocation(String value) {
    state = state.copyWith(startLocation: value);
  }

  void updateDestination(String value) {
    state = state.copyWith(destination: value);
  }

  void updateVehicleModel(String? value) {
    state = state.copyWith(vehicleModel: value);
  }

  void updateVehicleType(String? value) {
    // Reset vehicle model when type changes since old model may not be valid for new type
    state = state.copyWith(vehicleType: value, vehicleModel: null);
  }

  void updateOperationalRange(double value) {
    state = state.copyWith(operationalRange: value);
  }

  void updateCurrentBatteryCharge(double value) {
    state = state.copyWith(currentBatteryCharge: value);
  }

  void reset() {
    state = FormState();
  }

  TripPlan? createTrip() {
    if (!state.isValid) return null;

    return TripCalculator.createTripPlan(
      startLocation: state.startLocation,
      destination: state.destination,
      vehicleModel: state.vehicleModel!,
      vehicleType: state.vehicleType!,
      operationalRange: state.operationalRange,
      currentBatteryCharge: state.currentBatteryCharge,
    );
  }
}
