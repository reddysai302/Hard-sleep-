import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../services/audio_service.dart';

enum MissionType { math, barcode, motion }

class AlarmTriggerScreen extends StatefulWidget {
  final MissionType mission;
  const AlarmTriggerScreen({Key? key, this.mission = MissionType.math}) : super(key: key);

  @override
  State<AlarmTriggerScreen> createState() => _AlarmTriggerScreenState();
}

class _AlarmTriggerScreenState extends State<AlarmTriggerScreen> {
  final AudioService _audio = AudioService();

  // Math mission state
  int _a = 14, _b = 27;
  String _answer = '';
  String _status = '';

  // Motion mission state
  int _motionCount = 0;
  late StreamSubscription _accelSub;

  // Barcode mission state
  String _lastBarcode = '';

  @override
  void initState() {
    super.initState();
    _audio.startLooping();

    if (widget.mission == MissionType.motion) {
      _startMotionListener();
    }
  }

  void _startMotionListener() {
    _motionCount = 0;
    _accelSub = accelerometerEvents.listen((event) {
      // crude vertical motion detection
      if (event.y.abs() > 12) {
        setState(() {
          _motionCount += 1;
        });
        if (_motionCount >= 10) {
          _completeMission();
        }
      }
    });
  }

  void _onBarcodeDetected(Barcode barcode, MobileScannerArguments? args) {
    if (barcode.rawValue == null) return;
    setState(() {
      _lastBarcode = barcode.rawValue!;
    });
    // In a real app we'd compare with a saved value
    if (_lastBarcode.contains('000')) {
      _completeMission();
    }
  }

  void _submitMathAnswer() {
    final int? val = int.tryParse(_answer);
    if (val != null && val == (_a + _b)) {
      _completeMission();
    } else {
      setState(() => _status = 'Incorrect — try again');
    }
  }

  void _completeMission() {
    _audio.stop();
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  void dispose() {
    _audio.stop();
    if (widget.mission == MissionType.motion) {
      _accelSub.cancel();
    }
    super.dispose();
  }

  Widget _buildMath() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Solve to dismiss', style: Theme.of(context).textTheme.headline6),
        const SizedBox(height: 8),
        Text('$_a + $_b = ?', style: const TextStyle(fontSize: 34, color: Colors.white)),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48.0),
          child: TextField(
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(hintText: 'Answer', hintStyle: TextStyle(color: Colors.white54), filled: true, fillColor: Colors.black26),
            onChanged: (v) => _answer = v,
            onSubmitted: (_) => _submitMathAnswer(),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: _submitMathAnswer, child: const Text('Submit')),
        const SizedBox(height: 8),
        Text(_status, style: const TextStyle(color: Colors.redAccent)),
      ],
    );
  }

  Widget _buildBarcode() {
    return Column(
      children: [
        Expanded(
          child: Stack(children: [
            MobileScanner(onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              for (final b in barcodes) {
                _onBarcodeDetected(b, null);
              }
            }),
            Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(border: Border.all(color: Colors.greenAccent, width: 3)),
              ),
            ),
          ]),
        ),
        Container(height: 80, color: Colors.black45, child: Center(child: Text('Last: $_lastBarcode'))),
      ],
    );
  }

  Widget _buildMotion() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Do 10 repetitions to dismiss', style: TextStyle(fontSize: 22)),
        const SizedBox(height: 16),
        Text('$_motionCount / 10', style: const TextStyle(fontSize: 48, color: Colors.white)),
        const SizedBox(height: 16),
        const Text('Move device vertically with reasonable force'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (widget.mission) {
      case MissionType.math:
        body = _buildMath();
        break;
      case MissionType.barcode:
        body = _buildBarcode();
        break;
      case MissionType.motion:
        body = _buildMotion();
        break;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF050018),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Center(child: body)),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(child: ElevatedButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Snooze'))),
                  const SizedBox(width: 8),
                  Expanded(child: ElevatedButton(onPressed: _completeMission, child: const Text('Force Dismiss'))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
