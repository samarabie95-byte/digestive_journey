import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// قراءة الشرح صوتيًا باللغة العربية (تعتمد على محرك النطق في الجهاز).
class Speaker {
  static final FlutterTts _tts = FlutterTts();
  static bool _ready = false;
  static final ValueNotifier<bool> speaking = ValueNotifier<bool>(false);

  static Future<void> _init() async {
    if (_ready) return;
    _ready = true;
    await _tts.setLanguage('ar-SA');
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.0);
    _tts.setCompletionHandler(() => speaking.value = false);
    _tts.setCancelHandler(() => speaking.value = false);
    _tts.setErrorHandler((_) => speaking.value = false);
  }

  static Future<void> speak(String text) async {
    try {
      await _init();
      await _tts.stop();
      speaking.value = true;
      await _tts.speak(text);
    } catch (_) {
      speaking.value = false;
    }
  }

  static Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
    speaking.value = false;
  }
}
