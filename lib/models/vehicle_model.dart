class VehicleModel {
  final String name;
  final String type;
  final double defaultRange;

  VehicleModel({
    required this.name,
    required this.type,
    required this.defaultRange,
  });
}

class VehicleData {
  static final List<VehicleModel> vehicles = [
    // 2W (Two Wheeler)
    VehicleModel(name: 'Ather 450X', type: '2W', defaultRange: 105),
    VehicleModel(name: 'Ola S1 Pro', type: '2W', defaultRange: 135),
    VehicleModel(name: 'TVS iQube', type: '2W', defaultRange: 100),
    VehicleModel(name: 'Bajaj Chetak', type: '2W', defaultRange: 95),
    VehicleModel(name: 'Simple One', type: '2W', defaultRange: 203),

    // 3W (Three Wheeler)
    VehicleModel(name: 'Mahindra Treo', type: '3W', defaultRange: 130),
    VehicleModel(name: 'Piaggio Ape E-Xtra', type: '3W', defaultRange: 80),
    VehicleModel(name: 'OSM Rage+', type: '3W', defaultRange: 150),
    VehicleModel(name: 'Euler HiLoad', type: '3W', defaultRange: 120),

    // Loader
    VehicleModel(name: 'Tata Ace EV', type: 'Loader', defaultRange: 120),
    VehicleModel(name: 'Mahindra eAlfa Mini', type: 'Loader', defaultRange: 85),
    VehicleModel(name: 'Piaggio Ape E-Xtra', type: 'Loader', defaultRange: 100),
    VehicleModel(name: 'Omega Seiki Load', type: 'Loader', defaultRange: 110),
  ];

  static List<String> getVehicleTypes() {
    return ['2W', '3W', 'Loader'];
  }

  static List<VehicleModel> getVehiclesByType(String type) {
    return vehicles.where((v) => v.type == type).toList();
  }

  static VehicleModel? getVehicleByName(String name) {
    try {
      return vehicles.firstWhere((v) => v.name == name);
    } catch (e) {
      return null;
    }
  }
}
