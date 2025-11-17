import 'package:hive/hive.dart';

part 'trip_plan.g.dart';

@HiveType(typeId: 0)
class TripPlan extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String startLocation;

  @HiveField(2)
  final String destination;

  @HiveField(3)
  final String vehicleModel;

  @HiveField(4)
  final String vehicleType;

  @HiveField(5)
  final double operationalRange;

  @HiveField(6)
  final double currentBatteryCharge;

  @HiveField(7)
  final double totalDistance;

  @HiveField(8)
  final double availableRangeAtStart;

  @HiveField(9)
  final double availableRangeAtEnd;

  @HiveField(10)
  final double endingBatteryRange;

  @HiveField(11)
  final int rechargesNeeded;

  @HiveField(12)
  final double topUpCost;

  @HiveField(13)
  final double tripCost;

  @HiveField(14)
  final double savingsVsPetrol;

  @HiveField(15)
  final DateTime createdAt;

  @HiveField(16)
  final String routeOptimization;

  @HiveField(17)
  final String strategicSuggestion;

  TripPlan({
    required this.id,
    required this.startLocation,
    required this.destination,
    required this.vehicleModel,
    required this.vehicleType,
    required this.operationalRange,
    required this.currentBatteryCharge,
    required this.totalDistance,
    required this.availableRangeAtStart,
    required this.availableRangeAtEnd,
    required this.endingBatteryRange,
    required this.rechargesNeeded,
    required this.topUpCost,
    required this.tripCost,
    required this.savingsVsPetrol,
    required this.createdAt,
    required this.routeOptimization,
    required this.strategicSuggestion,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'startLocation': startLocation,
      'destination': destination,
      'vehicleModel': vehicleModel,
      'vehicleType': vehicleType,
      'operationalRange': operationalRange,
      'currentBatteryCharge': currentBatteryCharge,
      'totalDistance': totalDistance,
      'availableRangeAtStart': availableRangeAtStart,
      'availableRangeAtEnd': availableRangeAtEnd,
      'endingBatteryRange': endingBatteryRange,
      'rechargesNeeded': rechargesNeeded,
      'topUpCost': topUpCost,
      'tripCost': tripCost,
      'savingsVsPetrol': savingsVsPetrol,
      'createdAt': createdAt.toIso8601String(),
      'routeOptimization': routeOptimization,
      'strategicSuggestion': strategicSuggestion,
    };
  }

  factory TripPlan.fromJson(Map<String, dynamic> json) {
    return TripPlan(
      id: json['id'],
      startLocation: json['startLocation'],
      destination: json['destination'],
      vehicleModel: json['vehicleModel'],
      vehicleType: json['vehicleType'],
      operationalRange: json['operationalRange'],
      currentBatteryCharge: json['currentBatteryCharge'],
      totalDistance: json['totalDistance'],
      availableRangeAtStart: json['availableRangeAtStart'],
      availableRangeAtEnd: json['availableRangeAtEnd'],
      endingBatteryRange: json['endingBatteryRange'],
      rechargesNeeded: json['rechargesNeeded'],
      topUpCost: json['topUpCost'],
      tripCost: json['tripCost'],
      savingsVsPetrol: json['savingsVsPetrol'],
      createdAt: DateTime.parse(json['createdAt']),
      routeOptimization: json['routeOptimization'],
      strategicSuggestion: json['strategicSuggestion'],
    );
  }
}
