import 'package:flutter/material.dart';

class AlarmsScreen extends StatelessWidget {
  const AlarmsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Simple placeholder list of alarms
    return Scaffold(
      appBar: AppBar(title: const Text('Active Alarms')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF120330),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.alarm, color: Colors.white),
              title: Text('Weekday Alarm ${index + 1}', style: const TextStyle(color: Colors.white)),
              subtitle: const Text('07:30 • Math Mission', style: TextStyle(color: Colors.white70)),
              trailing: Switch(value: true, onChanged: (_) {}),
            ),
          );
        },
      ),
    );
  }
}
