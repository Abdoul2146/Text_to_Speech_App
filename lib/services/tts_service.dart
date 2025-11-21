import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../providers/settings_provider.dart';
import '../providers/language_provider.dart';

final ttsServiceProvider = Provider<TtsService>((ref) {
  final service = TtsService(ref);
  ref.onDispose(() => service.dispose());
  return service;
});

class TtsService {
  final FlutterTts flutterTts;
  final Ref ref;

  TtsService(this.ref) : flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;
    await flutterTts.stop();
    final rate = ref.read(speechRateProvider);
    final lang = ref.read(ttsLanguageProvider);
    await flutterTts.setSpeechRate(rate);
    await flutterTts.setLanguage(lang);
    await flutterTts.speak(text);
  }

  Future<void> stop() async {
    await flutterTts.stop();
  }

  void dispose() {
    flutterTts.stop();
  }
}
