import '../models/trip_plan.dart';

class TripCalculator {
  // Cost constants
  static const double costPerKmEV = 5.0;
  static const double costPerKmPetrol = 10.0;
  static const double costPerRecharge = 40.0;
  static const double costPerKmRecharge = 1.5;

  /// Calculate mock distance between two locations
  /// In real app, you'd use Google Distance Matrix API
  static double calculateDistance(String start, String destination) {
    // Mock distance calculation based on string hash
    // This simulates real-world distances between 10-200 km
    final hash = (start.hashCode + destination.hashCode).abs();
    final distance = 10 + (hash % 190).toDouble();
    return double.parse(distance.toStringAsFixed(2));
  }

  /// Calculate available range at start
  static double calculateAvailableRangeAtStart(
    double operationalRange,
    double currentBatteryCharge,
  ) {
    return (operationalRange * currentBatteryCharge) / 100;
  }

  /// Calculate available range at end
  static double calculateAvailableRangeAtEnd(
    double availableRangeAtStart,
    double totalDistance,
  ) {
    final range = availableRangeAtStart - totalDistance;
    return range > 0 ? range : 0;
  }

  /// Calculate ending battery percentage
  static double calculateEndingBatteryRange(
    double availableRangeAtEnd,
    double operationalRange,
  ) {
    final percentage = (availableRangeAtEnd / operationalRange) * 100;
    return double.parse(percentage.toStringAsFixed(2));
  }

  /// Calculate number of recharges needed
  static int calculateRechargesNeeded(
    double totalDistance,
    double availableRangeAtStart,
  ) {
    if (availableRangeAtStart >= totalDistance) return 0;
    return (totalDistance / availableRangeAtStart).ceil() - 1;
  }

  /// Calculate top-up cost
  static double calculateTopUpCost(
    int rechargesNeeded,
    double totalDistance,
  ) {
    // Using flat rate per recharge
    final cost = rechargesNeeded * costPerRecharge;
    return double.parse(cost.toStringAsFixed(2));
  }

  /// Calculate trip cost
  static double calculateTripCost(double totalDistance) {
    final cost = totalDistance * costPerKmEV;
    return double.parse(cost.toStringAsFixed(2));
  }

  /// Calculate savings vs petrol
  static double calculateSavingsVsPetrol(double totalDistance) {
    final savings = totalDistance * (costPerKmPetrol - costPerKmEV);
    return double.parse(savings.toStringAsFixed(2));
  }

  /// Generate route optimization insight
  static String generateRouteOptimization(
    double totalDistance,
    int rechargesNeeded,
  ) {
    final routes = [
      {
        'name': 'Highway Route',
        'distance': totalDistance,
        'recharges': rechargesNeeded,
        'cost': calculateTripCost(totalDistance),
      },
      {
        'name': 'City Route',
        'distance': totalDistance * 1.15,
        'recharges': rechargesNeeded + 1,
        'cost': calculateTripCost(totalDistance * 1.15),
      },
      {
        'name': 'Scenic Route',
        'distance': totalDistance * 1.25,
        'recharges': rechargesNeeded + 1,
        'cost': calculateTripCost(totalDistance * 1.25),
      },
    ];

    // Find best route (lowest cost)
    routes.sort((a, b) => (a['cost'] as double).compareTo(b['cost'] as double));
    final bestRoute = routes.first;

    return '${bestRoute['name']} offers lowest cost (₹${bestRoute['cost']}) with ${bestRoute['recharges']} recharge(s)';
  }

  /// Generate strategic suggestion
  static String generateStrategicSuggestion(
    double currentBatteryCharge,
    double endingBatteryRange,
    int rechargesNeeded,
    double totalDistance,
    double operationalRange,
  ) {
    if (rechargesNeeded == 0 && endingBatteryRange > 20) {
      return '✓ Trip possible without recharge. ${endingBatteryRange.toStringAsFixed(0)}% battery remaining at destination.';
    } else if (rechargesNeeded == 0 && endingBatteryRange <= 20) {
      return '⚠️ Low battery at destination (${endingBatteryRange.toStringAsFixed(0)}%). Consider charging before trip.';
    } else if (rechargesNeeded == 1) {
      return '⚡ One mid-trip recharge needed. Plan charging stop at halfway point.';
    } else {
      final additionalCharge =
          ((totalDistance - (operationalRange * currentBatteryCharge / 100)) /
                  operationalRange *
                  100)
              .ceil();
      return '⚠️ Multiple recharges needed. Add $additionalCharge% more charge to reduce stops.';
    }
  }

  /// Create complete trip plan with all calculations
  static TripPlan createTripPlan({
    required String startLocation,
    required String destination,
    required String vehicleModel,
    required String vehicleType,
    required double operationalRange,
    required double currentBatteryCharge,
  }) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final totalDistance = calculateDistance(startLocation, destination);
    final availableRangeAtStart = calculateAvailableRangeAtStart(
      operationalRange,
      currentBatteryCharge,
    );
    final availableRangeAtEnd = calculateAvailableRangeAtEnd(
      availableRangeAtStart,
      totalDistance,
    );
    final endingBatteryRange = calculateEndingBatteryRange(
      availableRangeAtEnd,
      operationalRange,
    );
    final rechargesNeeded = calculateRechargesNeeded(
      totalDistance,
      availableRangeAtStart,
    );
    final topUpCost = calculateTopUpCost(rechargesNeeded, totalDistance);
    final tripCost = calculateTripCost(totalDistance);
    final savingsVsPetrol = calculateSavingsVsPetrol(totalDistance);
    final routeOptimization = generateRouteOptimization(
      totalDistance,
      rechargesNeeded,
    );
    final strategicSuggestion = generateStrategicSuggestion(
      currentBatteryCharge,
      endingBatteryRange,
      rechargesNeeded,
      totalDistance,
      operationalRange,
    );

    return TripPlan(
      id: id,
      startLocation: startLocation,
      destination: destination,
      vehicleModel: vehicleModel,
      vehicleType: vehicleType,
      operationalRange: operationalRange,
      currentBatteryCharge: currentBatteryCharge,
      totalDistance: totalDistance,
      availableRangeAtStart: availableRangeAtStart,
      availableRangeAtEnd: availableRangeAtEnd,
      endingBatteryRange: endingBatteryRange,
      rechargesNeeded: rechargesNeeded,
      topUpCost: topUpCost,
      tripCost: tripCost,
      savingsVsPetrol: savingsVsPetrol,
      createdAt: DateTime.now(),
      routeOptimization: routeOptimization,
      strategicSuggestion: strategicSuggestion,
    );
  }
}
