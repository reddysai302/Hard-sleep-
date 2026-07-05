import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> startLooping() async {
    // Use a local asset or bundled sound. For scaffold demo we'll use a network tone placeholder.
    try {
      await _player.setReleaseMode(ReleaseMode.loop);
      // Start at low volume and ramp up
      await _player.setVolume(0.3);
      await _player.play(UrlSource('https://actions.google.com/sounds/v1/alarms/alarm_clock.ogg'));
      // Ramp up to 1.0 over 10 seconds
      for (int i = 1; i <= 7; i++) {
        await Future.delayed(const Duration(seconds: 1));
        await _player.setVolume(0.3 + (0.1 * i));
      }
    } catch (e) {
      // ignore errors in scaffold
    }
  }

  Future<void> stop() async {
    await _player.stop();
  }
}
