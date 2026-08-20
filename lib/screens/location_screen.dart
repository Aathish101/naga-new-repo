import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // The GPS location for the stick (Chennai)
    final LatLng stickLocation = const LatLng(13.0827, 80.2707);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Location', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: stickLocation,
              initialZoom: 15.0, 
            ),
            children: [
              // 1. The Map Background
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.smart_blind_stick',
              ),
              
              // 2. NEW FEATURE: THE SAFE ZONE CIRCLE!
              CircleLayer(
                circles: [
                  CircleMarker(
                    point: stickLocation,
                    color: Colors.blue.withAlpha(50), // Beautiful transparent blue fill
                    borderColor: Colors.blue,         // Solid blue outline
                    borderStrokeWidth: 2,
                    useRadiusInMeter: true,
                    radius: 500,                      // 500-meter radius safe zone!
                  ),
                ],
              ),

              // 3. The Red Pin (Drawn on top of the circle)
              MarkerLayer(
                markers: [
                  Marker(
                    point: stickLocation,
                    width: 60,
                    height: 60,
                    child: const Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 50,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // The Floating Location Card
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 10,
              shadowColor: Colors.black26,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Theme.of(context).primaryColor, size: 30),
                        const SizedBox(width: 10),
                        const Text('Current Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text('Stick is inside the Safe Zone.', style: TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    const Text('Updated: Just now', style: TextStyle(color: Colors.grey, fontSize: 14)),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 14)
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Calculating fastest route to stick...')),
                          );
                        },
                        child: const Text('Get Directions', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}