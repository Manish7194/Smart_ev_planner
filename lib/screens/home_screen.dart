import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/vehicle_model.dart';
import '../providers/trip_provider.dart';
import '../widgets/trip_summary_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(formProvider);
    final currentTrip = ref.watch(currentTripProvider);
    final formNotifier = ref.read(formProvider.notifier);
    final savedTripsNotifier = ref.read(savedTripsProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.green[700],
        title: const Text(
          'Smart EV Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('About'),
                  content: const Text(
                    'Plan your EV trips efficiently with real-time calculations for distance, battery usage, and cost estimation.\n\nPowered by HUM Mobility',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green[700]!, Colors.green[500]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Plan Your Trip',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Calculate distance, battery usage, and costs',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            // Form Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Start Location
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Start Location',
                          prefixIcon:
                              Icon(Icons.location_on, color: Colors.green[700]),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                        ),
                        onChanged: (value) {
                          formNotifier.updateStartLocation(value);
                          print('Start location updated: $value');
                        },
                      ),
                      const SizedBox(height: 16),

                      // Destination
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Destination',
                          prefixIcon: Icon(Icons.flag, color: Colors.red[700]),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                        ),
                        onChanged: (value) {
                          formNotifier.updateDestination(value);
                          print('Destination updated: $value');
                        },
                      ),
                      const SizedBox(height: 16),

                      // Vehicle Type
                      DropdownButtonFormField<String>(
                        initialValue: formState.vehicleType,
                        decoration: InputDecoration(
                          labelText: 'Vehicle Type',
                          prefixIcon:
                              Icon(Icons.electric_car, color: Colors.blue[700]),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                        ),
                        items: VehicleData.getVehicleTypes()
                            .map((type) => DropdownMenuItem(
                                  value: type,
                                  child: Text(type),
                                ))
                            .toList(),
                        onChanged: (value) {
                          formNotifier.updateVehicleType(value);
                          print('Vehicle type updated: $value');
                        },
                      ),
                      const SizedBox(height: 16),

                      // Vehicle Model
                      if (formState.vehicleType != null)
                        DropdownButtonFormField<String>(
                          key: ValueKey(formState
                              .vehicleType), // Add key to rebuild when type changes
                          initialValue: VehicleData.getVehiclesByType(
                                      formState.vehicleType!)
                                  .any((v) => v.name == formState.vehicleModel)
                              ? formState.vehicleModel
                              : null, // Reset if invalid
                          decoration: InputDecoration(
                            labelText: 'Vehicle Model',
                            prefixIcon: Icon(Icons.directions_car,
                                color: Colors.orange[700]),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                  color: Colors.green[700]!, width: 2),
                            ),
                          ),
                          items: VehicleData.getVehiclesByType(
                                  formState.vehicleType!)
                              .map((vehicle) => DropdownMenuItem(
                                    value: vehicle.name,
                                    child: Text(vehicle.name),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            formNotifier.updateVehicleModel(value);
                            final vehicle =
                                VehicleData.getVehicleByName(value!);
                            if (vehicle != null) {
                              formNotifier
                                  .updateOperationalRange(vehicle.defaultRange);
                            }
                            print('Vehicle model updated: $value');
                          },
                        ),
                      if (formState.vehicleType != null)
                        const SizedBox(height: 16),

                      // Operational Range
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Operational Range per Charge (km)',
                          prefixIcon:
                              Icon(Icons.speed, color: Colors.purple[700]),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: Colors.green[700]!, width: 2),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        controller: TextEditingController(
                          text: formState.operationalRange.toString(),
                        ),
                        onChanged: (value) {
                          final range = double.tryParse(value);
                          if (range != null) {
                            formNotifier.updateOperationalRange(range);
                          }
                        },
                      ),
                      const SizedBox(height: 24),

                      // Battery Charge Slider
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Current Battery Charge',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green[100],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${formState.currentBatteryCharge.toInt()}%',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green[900],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: Colors.green[700],
                              inactiveTrackColor: Colors.green[100],
                              thumbColor: Colors.green[700],
                              overlayColor: Colors.green[100],
                              valueIndicatorColor: Colors.green[700],
                            ),
                            child: Slider(
                              value: formState.currentBatteryCharge,
                              min: 0,
                              max: 100,
                              divisions: 20,
                              label:
                                  '${formState.currentBatteryCharge.toInt()}%',
                              onChanged:
                                  formNotifier.updateCurrentBatteryCharge,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Plan Trip Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          onPressed: () {
                            print('🔘 Plan Trip button pressed');
                            print('Form valid: ${formState.isValid}');
                            print('Start: ${formState.startLocation}');
                            print('Destination: ${formState.destination}');
                            print('Vehicle Model: ${formState.vehicleModel}');
                            print('Vehicle Type: ${formState.vehicleType}');

                            if (formState.isValid) {
                              try {
                                final trip = formNotifier.createTrip();
                                if (trip != null) {
                                  print('✅ Trip created successfully');
                                  // Update the current trip provider
                                  ref.read(currentTripProvider.notifier).state =
                                      trip;

                                  // Show success message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Row(
                                        children: [
                                          Icon(Icons.check_circle,
                                              color: Colors.white),
                                          SizedBox(width: 12),
                                          Text(
                                              'Trip calculated! Scroll down to see details.'),
                                        ],
                                      ),
                                      backgroundColor: Colors.green[700],
                                      behavior: SnackBarBehavior.floating,
                                      duration: const Duration(seconds: 3),
                                    ),
                                  );

                                  // Scroll to show trip summary
                                  Future.delayed(
                                      const Duration(milliseconds: 300), () {
                                    Scrollable.ensureVisible(
                                      context,
                                      duration:
                                          const Duration(milliseconds: 500),
                                      curve: Curves.easeInOut,
                                    );
                                  });
                                } else {
                                  print('❌ Failed to create trip');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Failed to create trip. Please try again.'),
                                      backgroundColor: Colors.red,
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              } catch (e) {
                                print('❌ Error creating trip: $e');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: $e'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            } else {
                              print('❌ Form is not valid');
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please fill in all fields'),
                                  backgroundColor: Colors.orange,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calculate, size: 24),
                              SizedBox(width: 8),
                              Text(
                                'Plan Trip',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Trip Summary Section
            if (currentTrip != null) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: TripSummaryCard(
                  trip: currentTrip,
                  onSave: () async {
                    try {
                      await savedTripsNotifier.addTrip(currentTrip);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.white),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Text('Trip plan saved successfully!'),
                                ),
                              ],
                            ),
                            backgroundColor: Colors.green[700],
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error saving trip: $e'),
                            backgroundColor: Colors.red,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
