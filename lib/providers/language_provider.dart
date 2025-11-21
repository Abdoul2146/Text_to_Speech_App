import 'package:flutter_riverpod/flutter_riverpod.dart';

class TtsLanguageNotifier extends Notifier<String> {
  @override
  String build() => 'en-US'; // default

  void setLanguage(String lang) => state = lang;
}

final ttsLanguageProvider = NotifierProvider<TtsLanguageNotifier, String>(
  TtsLanguageNotifier.new,
);
