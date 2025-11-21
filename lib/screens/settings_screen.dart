import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/language_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speechRate = ref.watch(speechRateProvider);
    final themeMode = ref.watch(themeModeProvider);
    final ttsLanguage = ref.watch(ttsLanguageProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Speech Rate'),
            subtitle: Slider(
              value: speechRate,
              min: 0.5,
              max: 2.0,
              divisions: 15,
              label: speechRate.toStringAsFixed(2),
              onChanged: (v) =>
                  ref.read(speechRateProvider.notifier).setRate(v),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            title: const Text('TTS Language'),
            subtitle: Text(
              ttsLanguage == 'en-US' ? 'English (US)' : 'English (Nigeria)',
            ),
            trailing: DropdownButton<String>(
              value: ttsLanguage,
              items: const [
                DropdownMenuItem(value: 'en-US', child: Text('English (US)')),
                DropdownMenuItem(
                  value: 'en-NG',
                  child: Text('English (Nigeria)'),
                ),
              ],
              onChanged: (lang) {
                if (lang != null) {
                  ref.read(ttsLanguageProvider.notifier).setLanguage(lang);
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            title: const Text('Theme'),
            subtitle: Text(
              themeMode == ThemeMode.dark
                  ? 'Dark'
                  : themeMode == ThemeMode.system
                  ? 'System'
                  : 'Light',
            ),
            trailing: PopupMenuButton<ThemeMode>(
              onSelected: (m) =>
                  ref.read(themeModeProvider.notifier).setTheme(m),
              itemBuilder: (ctx) => const [
                PopupMenuItem(value: ThemeMode.light, child: Text('Light')),
                PopupMenuItem(value: ThemeMode.system, child: Text('System')),
                PopupMenuItem(value: ThemeMode.dark, child: Text('Dark')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
