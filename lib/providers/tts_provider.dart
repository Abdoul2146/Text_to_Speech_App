// lib/providers/tts_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/tts_service.dart';

/// Enum to represent the current state of the TTS engine.
enum TtsState { playing, stopped, paused }

// --- 1. TTS State Provider (Monitored by UI) ---
/// Provides the current status of the Text-to-Speech engine.
final ttsStateProvider = StateProvider<TtsState>((ref) => TtsState.stopped);

// --- 2. TTS Service Provider (Holds the implementation) ---
/// Provides the TtsService instance, managing its lifecycle.
final ttsServiceProvider = Provider<TtsService>((ref) {
  // Initialize the service, passing the ref so the service can update the state providers
  final service = TtsService(ref);

  // Dispose of the service when the provider is no longer used
  ref.onDispose(() => service.dispose());

  return service;
});
