import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpeechRateNotifier extends Notifier<double> {
  @override
  double build() => 0.7;

  // Public method to update state safely from UI
  void setRate(double rate) => state = rate;
}

final speechRateProvider = NotifierProvider<SpeechRateNotifier, double>(
  SpeechRateNotifier.new,
);
