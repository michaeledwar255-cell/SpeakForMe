import 'package:flutter_tts/flutter_tts.dart';

import 'app_settings_service.dart';

class TextToSpeechService {
  final FlutterTts _tts = FlutterTts();

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    _isInitialized = true;

    await _tts.setLanguage("ar");
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.awaitSpeakCompletion(true);
  }

  Future<void> speak(String text) async {
    final settings = AppSettingsService.instance;

    if (!settings.soundEnabled) {
      await _tts.stop();
      return;
    }

    await _tts.stop();

    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }
}
