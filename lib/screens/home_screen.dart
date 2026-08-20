import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // THE CURVED CORAL HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 70, left: 20, right: 20, bottom: 40),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart Blind Stick',
                  style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Guiding Every Step',
                  style: TextStyle(color: Colors.white70, fontSize: 18, fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 24),
                // The monitoring card
                Card(
                  color: Colors.black12,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.shield, color: Colors.white, size: 20),
                        SizedBox(width: 10),
                        Text('System is actively monitoring.', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // THE SCROLLABLE CONTENT BELOW THE HEADER
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('Quick Overview', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                
                // MAIN STATUS CARD
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15, offset: Offset(0, 5))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle),
                        child: const Icon(Icons.check_circle, color: Colors.green, size: 30),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('All Systems Safe', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text('No obstacles detected nearby.', style: TextStyle(color: Colors.grey, fontSize: 14)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // TWO SMALL WIDGETS
                Row(
                  children: [
                    Expanded(child: _buildMiniCard('Battery', '92%', Icons.battery_charging_full, Colors.green)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMiniCard('Daily Steps', '4,230', Icons.directions_walk, Theme.of(context).primaryColor)),
                  ],
                ),

                const SizedBox(height: 30),
                const Text('App Capabilities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),

                // NEW: BEAUTIFUL FEATURE CARDS
                _buildFeatureCard(
                  title: 'Live GPS Tracking',
                  description: 'Monitor the exact location of the smart stick on an interactive real-time map.',
                  icon: Icons.my_location,
                  iconColor: Colors.blue,
                ),
                
                _buildFeatureCard(
                  title: 'Obstacle Alerts',
                  description: 'Receive instant push notifications if the stick detects sudden drops or hazards.',
                  icon: Icons.sensors,
                  iconColor: Colors.orange,
                ),

                _buildFeatureCard(
                  title: 'Safe Zone Geofencing',
                  description: 'Set custom boundaries and get notified immediately if the user leaves the safe area.',
                  icon: Icons.share_location,
                  iconColor: Colors.purple,
                ),

                // This extra space ensures the scroll goes far enough up so the SOS button doesn't cover your cards
                const SizedBox(height: 80), 
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper for the top small cards
  Widget _buildMiniCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15, offset: Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
        ],
      ),
    );
  }

  // NEW: Helper to draw the sleek feature boxes
  Widget _buildFeatureCard({required String title, required String description, required IconData icon, required Color iconColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: iconColor.withAlpha(30), // Gives a beautiful soft background color matching the icon
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 6),
                Text(description, style: const TextStyle(fontSize: 13, color: Colors.grey, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}