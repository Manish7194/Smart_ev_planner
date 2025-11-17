import 'package:hive_flutter/hive_flutter.dart';
import '../models/trip_plan.dart';

class StorageService {
  static const String tripBoxName = 'trips';
  static Box<TripPlan>? _tripBox;

  /// Initialize Hive and open boxes
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TripPlanAdapter());
    _tripBox = await Hive.openBox<TripPlan>(tripBoxName);
  }

  /// Get trip box
  static Box<TripPlan> get tripBox {
    if (_tripBox == null || !_tripBox!.isOpen) {
      throw Exception('Trip box not initialized. Call init() first.');
    }
    return _tripBox!;
  }

  /// Save a trip plan
  static Future<void> saveTripPlan(TripPlan trip) async {
    try {
      await tripBox.put(trip.id, trip);
      print('✅ Trip saved successfully: ${trip.id}');
    } catch (e) {
      print('❌ Error saving trip: $e');
      rethrow;
    }
  }

  /// Get all trip plans
  static List<TripPlan> getAllTripPlans() {
    return tripBox.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  /// Get a specific trip plan by ID
  static TripPlan? getTripPlan(String id) {
    return tripBox.get(id);
  }

  /// Delete a trip plan
  static Future<void> deleteTripPlan(String id) async {
    await tripBox.delete(id);
  }

  /// Delete all trip plans
  static Future<void> deleteAllTripPlans() async {
    await tripBox.clear();
  }

  /// Get trip count
  static int getTripCount() {
    return tripBox.length;
  }

  /// Check if a trip exists
  static bool tripExists(String id) {
    return tripBox.containsKey(id);
  }

  /// Close all boxes (call on app dispose)
  static Future<void> dispose() async {
    await _tripBox?.close();
  }
}
