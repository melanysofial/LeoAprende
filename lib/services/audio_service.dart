import 'package:flutter_tts/flutter_tts.dart';

class AudioService {
  AudioService() {
    _tts.setLanguage('es-EC');
    _tts.setSpeechRate(0.4);
  }

  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }
}
