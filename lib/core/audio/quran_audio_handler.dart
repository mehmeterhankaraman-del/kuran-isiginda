import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

class QuranAudioController {
  final AudioPlayer player = AudioPlayer();

  Future<void> init() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());

    // Telefon çaldığında veya başka bir ses kesintisinde otomatik duraklat
    session.interruptionEventStream.listen((event) {
      if (event.begin) {
        if (player.playing) player.pause();
      } else if (event.type == AudioInterruptionType.pause) {
        player.play();
      }
    });
  }

  Future<void> setSpeed(double speed) => player.setSpeed(speed);

  Future<void> dispose() => player.dispose();
}
