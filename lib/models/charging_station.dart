class ChargingStation {
  final String name;
  final String address;
  final String city;
  final String type; // Fast / Slow
  final double latitude;
  final double longitude;
  final List<String> connectorTypes;
  final bool isOperational;

  ChargingStation({
    required this.name,
    required this.address,
    required this.city,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.connectorTypes,
    this.isOperational = true,
  });
}

class ChargingStationData {
  static final List<ChargingStation> stations = [
    ChargingStation(
      name: 'HUM Charging Hub - Connaught Place',
      address: 'Rajiv Chowk, Connaught Place',
      city: 'Delhi',
      type: 'Fast',
      latitude: 28.6328,
      longitude: 77.2197,
      connectorTypes: ['Type 2', 'CCS', 'CHAdeMO'],
    ),
    ChargingStation(
      name: 'Green Energy Station - Saket',
      address: 'District Centre, Saket',
      city: 'Delhi',
      type: 'Fast',
      latitude: 28.5244,
      longitude: 77.2066,
      connectorTypes: ['Type 2', 'CCS'],
    ),
    ChargingStation(
      name: 'EV Power Point - Nehru Place',
      address: 'Metro Station, Nehru Place',
      city: 'Delhi',
      type: 'Slow',
      latitude: 28.5494,
      longitude: 77.2501,
      connectorTypes: ['Type 2'],
    ),
    ChargingStation(
      name: 'HUM Charging Hub - Cyber City',
      address: 'DLF Cyber City, Sector 24',
      city: 'Gurugram',
      type: 'Fast',
      latitude: 28.4942,
      longitude: 77.0868,
      connectorTypes: ['Type 2', 'CCS', 'CHAdeMO'],
    ),
    ChargingStation(
      name: 'Quick Charge Station - MG Road',
      address: 'MG Road Metro Station',
      city: 'Gurugram',
      type: 'Fast',
      latitude: 28.4817,
      longitude: 77.0871,
      connectorTypes: ['Type 2', 'CCS'],
    ),
    ChargingStation(
      name: 'EcoCharge - Sector 18',
      address: 'Atta Market, Sector 18',
      city: 'Noida',
      type: 'Slow',
      latitude: 28.5688,
      longitude: 77.3247,
      connectorTypes: ['Type 2'],
    ),
    ChargingStation(
      name: 'PowerUp Station - Rajouri Garden',
      address: 'Metro Station, Rajouri Garden',
      city: 'Delhi',
      type: 'Fast',
      latitude: 28.6410,
      longitude: 77.1204,
      connectorTypes: ['Type 2', 'CCS'],
    ),
    ChargingStation(
      name: 'HUM Charging Hub - Dwarka',
      address: 'Sector 21, Dwarka',
      city: 'Delhi',
      type: 'Fast',
      latitude: 28.5921,
      longitude: 77.0460,
      connectorTypes: ['Type 2', 'CCS', 'CHAdeMO'],
    ),
    ChargingStation(
      name: 'Green Volt Station - Lajpat Nagar',
      address: 'Central Market, Lajpat Nagar',
      city: 'Delhi',
      type: 'Slow',
      latitude: 28.5677,
      longitude: 77.2433,
      connectorTypes: ['Type 2'],
    ),
    ChargingStation(
      name: 'Rapid Charge Point - Vaishali',
      address: 'Metro Station, Vaishali',
      city: 'Ghaziabad',
      type: 'Fast',
      latitude: 28.6490,
      longitude: 77.3410,
      connectorTypes: ['Type 2', 'CCS'],
    ),
  ];

  static List<ChargingStation> getStationsByCity(String city) {
    return stations.where((s) => s.city == city).toList();
  }

  static List<String> getAllCities() {
    return stations.map((s) => s.city).toSet().toList()..sort();
  }
}
