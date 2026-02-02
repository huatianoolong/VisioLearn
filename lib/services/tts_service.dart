import 'package:flutter_tts/flutter_tts.dart';
import 'dart:io';

class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  TtsService._internal();

  final FlutterTts _flutterTts = FlutterTts();

  Future<void> speak(String text, String language) async {
    await _flutterTts.stop();

    if (Platform.isAndroid) {
      try {
        await _flutterTts.setEngine("com.google.android.tts");
      } catch (e) {
        print("Google TTS engine not found, using default.");
      }
    }

    if (language == 'ms-MY' || language == 'ms') {
      await _flutterTts.setLanguage('ms-MY');
    } else if (language == 'en-GB' || language == 'en') {
      await _flutterTts.setLanguage('en-GB');
    } else {
      await _flutterTts.setLanguage(language);
    }
    
    await _flutterTts.setPitch(0.8); 

    await _flutterTts.setSpeechRate(0.4);

    await _flutterTts.setVolume(1.0);
    
    await _flutterTts.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }
}