import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> speak(String text, String langCode) async {
    await _tts.stop();
    await _tts.setLanguage(_getLocale(langCode));
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  static String _getLocale(String code) {
    switch (code) {
      case 'es':
        return 'es-ES';
      case 'de':
        return 'de-DE';
      case 'ur':
        return 'ur-PK';
      case 'it':
        return 'it-IT';
      default:
        return 'en-US';
    }
  }
}
