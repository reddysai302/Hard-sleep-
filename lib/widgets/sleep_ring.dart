import 'package:flutter/widgets.dart';

class SleepRing extends StatelessWidget {
  const SleepRing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [Colors.purple.shade900, const Color(0xFF0A0226)]),
        boxShadow: [BoxShadow(color: Colors.pinkAccent.withOpacity(0.3), blurRadius: 20, spreadRadius: 4)],
      ),
      child: const Center(child: Text('Sleep Ring', style: TextStyle(fontSize: 20, color: Colors.white))),
    );
  }
}
