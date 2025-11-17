import 'package:flutter/material.dart';
import '../models/charging_station.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({Key? key}) : super(key: key);

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.teal[700],
        title: const Text(
          'Tips & Stations',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'EV Tips'),
            Tab(text: 'Charging Stations'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          TipsTab(),
          ChargingStationsTab(),
        ],
      ),
    );
  }
}

class TipsTab extends StatelessWidget {
  const TipsTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tips = [
      {
        'icon': Icons.battery_charging_full,
        'title': 'Optimal Charging',
        'description':
            'Keep battery between 20-80% for longer battery life. Avoid frequent 0-100% charging cycles.',
        'color': Colors.green,
      },
      {
        'icon': Icons.ac_unit,
        'title': 'Climate Control',
        'description':
            'Pre-condition your EV while plugged in to save battery. Limit AC/heating usage during trips.',
        'color': Colors.blue,
      },
      {
        'icon': Icons.speed,
        'title': 'Driving Efficiency',
        'description':
            'Maintain steady speeds between 40-60 km/h for maximum range. Use eco mode when possible.',
        'color': Colors.orange,
      },
      {
        'icon': Icons.trending_down,
        'title': 'Regenerative Braking',
        'description':
            'Use regenerative braking to recover energy. Coast to stops instead of hard braking.',
        'color': Colors.purple,
      },
      {
        'icon': Icons.tire_repair,
        'title': 'Tire Pressure',
        'description':
            'Check tire pressure regularly. Properly inflated tires improve range by up to 3%.',
        'color': Colors.red,
      },
      {
        'icon': Icons.route,
        'title': 'Route Planning',
        'description':
            'Plan routes with charging stations. Avoid hills and traffic when possible for better efficiency.',
        'color': Colors.indigo,
      },
      {
        'icon': Icons.wb_sunny,
        'title': 'Weather Impact',
        'description':
            'Extreme heat or cold reduces range. Park in shade during summer and garage during winter.',
        'color': Colors.amber,
      },
      {
        'icon': Icons.engineering,
        'title': 'Regular Maintenance',
        'description':
            'Service your EV regularly. Keep software updated for optimal performance and efficiency.',
        'color': Colors.teal,
      },
      {
        'icon': Icons.local_shipping,
        'title': 'Load Management',
        'description':
            'Avoid carrying unnecessary weight. Every 50kg reduces range by approximately 1-2%.',
        'color': Colors.brown,
      },
      {
        'icon': Icons.ev_station,
        'title': 'Fast Charging',
        'description':
            'Use fast charging sparingly. Slow charging is better for battery health in the long run.',
        'color': Colors.pink,
      },
    ];

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal[700]!, Colors.teal[500]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'EV Driving Tips',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Maximize your EV\'s efficiency and battery life',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tips.length,
            itemBuilder: (context, index) {
              final tip = tips[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: (tip['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          tip['icon'] as IconData,
                          color: tip['color'] as Color,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tip['title'] as String,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              tip['description'] as String,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class ChargingStationsTab extends StatefulWidget {
  const ChargingStationsTab({Key? key}) : super(key: key);

  @override
  State<ChargingStationsTab> createState() => _ChargingStationsTabState();
}

class _ChargingStationsTabState extends State<ChargingStationsTab> {
  String? selectedCity;
  List<ChargingStation> filteredStations = ChargingStationData.stations;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal[700]!, Colors.teal[500]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Charging Stations',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${filteredStations.length} station${filteredStations.length == 1 ? '' : 's'} available',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: DropdownButtonFormField<String>(
            initialValue: selectedCity,
            decoration: InputDecoration(
              labelText: 'Filter by City',
              prefixIcon: const Icon(Icons.location_city),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('All Cities'),
              ),
              ...ChargingStationData.getAllCities().map((city) {
                return DropdownMenuItem(
                  value: city,
                  child: Text(city),
                );
              }).toList(),
            ],
            onChanged: (value) {
              setState(() {
                selectedCity = value;
                if (value == null) {
                  filteredStations = ChargingStationData.stations;
                } else {
                  filteredStations =
                      ChargingStationData.getStationsByCity(value);
                }
              });
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: filteredStations.length,
            itemBuilder: (context, index) {
              final station = filteredStations[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: station.type == 'Fast'
                                  ? Colors.orange[100]
                                  : Colors.blue[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.ev_station,
                              color: station.type == 'Fast'
                                  ? Colors.orange[700]
                                  : Colors.blue[700],
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  station.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: station.type == 'Fast'
                                            ? Colors.orange[100]
                                            : Colors.blue[100],
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        station.type,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: station.type == 'Fast'
                                              ? Colors.orange[900]
                                              : Colors.blue[900],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    if (station.isOperational)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.green[100],
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          'Operational',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green[900],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              station.address,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.location_city,
                              size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            station.city,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: station.connectorTypes.map((connector) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.power,
                                    size: 14, color: Colors.grey[700]),
                                const SizedBox(width: 4),
                                Text(
                                  connector,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[800],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
