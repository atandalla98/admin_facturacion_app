import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsState { initializing, ready, playing, stopped, paused, continued }

final ttsProvider = StateNotifierProvider<TtsNotifier, TtsState>((ref) {
  return TtsNotifier();
});

class TtsNotifier extends StateNotifier<TtsState> {
  final FlutterTts _flutterTts = FlutterTts();
  String? engine;
  bool isInitialized = false;

  TtsNotifier() : super(TtsState.initializing) {
    _initializeTts();
  }

  Future<void> _initializeTts() async {
    try {
      if (!kIsWeb && Platform.isAndroid) {
        await _initializeDefaultEngine();
      }

      _flutterTts.setStartHandler(() {
        state = TtsState.playing;
      });

      _flutterTts.setCompletionHandler(() {
        state = TtsState.stopped;
      });

      _flutterTts.setCancelHandler(() {
        state = TtsState.stopped;
      });

      _flutterTts.setErrorHandler((msg) {
        state = TtsState.stopped;
        print("Error in TTS: $msg");
      });

      isInitialized = true;
      state = TtsState.ready; // Listo para usar
    } catch (e) {
      print("Error initializing TTS: $e");
      state = TtsState.stopped;
    }
  }

  Future<void> _initializeDefaultEngine() async {
    var engines = await _flutterTts.getEngines;
    if (engines.isNotEmpty) {
      await _flutterTts.setEngine(engines.first);
      engine = engines.first;
      print("Default engine selected: ${engines.first}");
    } else {
      throw Exception("No TTS engine found");
    }
  }

  Future<void> speak(String message) async {
    if (!isInitialized) {
      print("TTS is not initialized yet.");
      return;
    }

    await _flutterTts.setVolume(0.1);
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setPitch(0.7);
    await _flutterTts.speak(message);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
    state = TtsState.stopped;
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }
}
