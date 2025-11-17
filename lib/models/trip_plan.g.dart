// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_plan.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripPlanAdapter extends TypeAdapter<TripPlan> {
  @override
  final int typeId = 0;

  @override
  TripPlan read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TripPlan(
      id: fields[0] as String,
      startLocation: fields[1] as String,
      destination: fields[2] as String,
      vehicleModel: fields[3] as String,
      vehicleType: fields[4] as String,
      operationalRange: fields[5] as double,
      currentBatteryCharge: fields[6] as double,
      totalDistance: fields[7] as double,
      availableRangeAtStart: fields[8] as double,
      availableRangeAtEnd: fields[9] as double,
      endingBatteryRange: fields[10] as double,
      rechargesNeeded: fields[11] as int,
      topUpCost: fields[12] as double,
      tripCost: fields[13] as double,
      savingsVsPetrol: fields[14] as double,
      createdAt: fields[15] as DateTime,
      routeOptimization: fields[16] as String,
      strategicSuggestion: fields[17] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TripPlan obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.startLocation)
      ..writeByte(2)
      ..write(obj.destination)
      ..writeByte(3)
      ..write(obj.vehicleModel)
      ..writeByte(4)
      ..write(obj.vehicleType)
      ..writeByte(5)
      ..write(obj.operationalRange)
      ..writeByte(6)
      ..write(obj.currentBatteryCharge)
      ..writeByte(7)
      ..write(obj.totalDistance)
      ..writeByte(8)
      ..write(obj.availableRangeAtStart)
      ..writeByte(9)
      ..write(obj.availableRangeAtEnd)
      ..writeByte(10)
      ..write(obj.endingBatteryRange)
      ..writeByte(11)
      ..write(obj.rechargesNeeded)
      ..writeByte(12)
      ..write(obj.topUpCost)
      ..writeByte(13)
      ..write(obj.tripCost)
      ..writeByte(14)
      ..write(obj.savingsVsPetrol)
      ..writeByte(15)
      ..write(obj.createdAt)
      ..writeByte(16)
      ..write(obj.routeOptimization)
      ..writeByte(17)
      ..write(obj.strategicSuggestion);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripPlanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
