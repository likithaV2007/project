import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  static final TTSService _instance = TTSService._internal();
  factory TTSService() => _instance;
  TTSService._internal();

  final FlutterTts _flutterTts = FlutterTts();
  bool _isEnabled = false;

  bool get isEnabled => _isEnabled;

  Future<void> initialize() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(0.8);
    await _flutterTts.setPitch(1.0);
  }

  void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  Future<void> speak(String text) async {
    if (_isEnabled && text.isNotEmpty) {
      await _flutterTts.speak(text);
    }
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  Future<void> speakInstruction(String instruction) async {
    if (_isEnabled) {
      await speak('Instruction: $instruction');
    }
  }

  Future<void> speakButtonLabel(String label) async {
    if (_isEnabled) {
      await speak('Button: $label');
    }
  }

  Future<void> speakScreenTitle(String title) async {
    if (_isEnabled) {
      await speak('Screen: $title');
    }
  }
}