import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Recent Alerts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Today', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 10),
          _buildAlertCard('Emergency Button Pressed', '10:45 AM', Icons.warning_rounded, Colors.red),
          _buildAlertCard('Obstacle Avoided (Stairs)', '09:30 AM', Icons.shield, Colors.orange),
          _buildAlertCard('Stick Powered On', '08:00 AM', Icons.check_circle, Colors.green),
          
          const SizedBox(height: 20),
          const Text('Yesterday', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 10),
          _buildAlertCard('Low Battery Warning (20%)', '08:15 PM', Icons.battery_alert, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildAlertCard(String title, String time, IconData icon, Color iconColor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      shadowColor: Colors.black12,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.grey[200], shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(time, style: const TextStyle(color: Colors.grey)),
        ),
      ),
    );
  }
}