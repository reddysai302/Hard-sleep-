import 'package:flutter/material.dart';
import '../screens/alarms_screen.dart';
import '../screens/alarm_trigger_screen.dart';
import '../widgets/sleep_ring.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hard Sleep'),
        backgroundColor: const Color(0xFF0A0226),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            const Center(child: SleepRing()),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF007F),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AlarmsScreen()));
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text('Manage Alarms', style: TextStyle(fontSize: 18)),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // For demo: open the AlarmTriggerScreen with default mission
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AlarmTriggerScreen()));
              },
              child: const Text('Trigger Demo Alarm Screen'),
            ),
            const Spacer(),
            // Placeholder for banner
            Container(
              height: 60,
              color: Colors.black12,
              child: const Center(child: Text('Banner Ad placeholder')),
            ),
          ],
        ),
      ),
    );
  }
}
