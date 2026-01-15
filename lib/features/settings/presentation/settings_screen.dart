import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:manipuri_calendar/features/settings/presentation/settings_provider.dart';
import 'package:manipuri_calendar/features/settings/presentation/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('App Language'),
            subtitle: Text(currentLocale.languageCode == 'en' ? 'English' : 'Manipuri (Meiteilon)'),
            trailing: Switch(
              value: currentLocale.languageCode != 'en',
              onChanged: (value) {
                ref.read(localeStateProvider.notifier).toggleLanguage();
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('Theme'),
            subtitle: const Text('Light / Dark / System'),
            trailing: DropdownButton<ThemeMode>(
              value: ref.watch(themeStateProvider),
              onChanged: (ThemeMode? newValue) {
                if (newValue != null) {
                  ref.read(themeStateProvider.notifier).setTheme(newValue);
                }
              },
              items: const [
                 DropdownMenuItem(value: ThemeMode.system, child: Text("System")),
                 DropdownMenuItem(value: ThemeMode.light, child: Text("Light")),
                 DropdownMenuItem(value: ThemeMode.dark, child: Text("Dark")),
              ],
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info),
            title: Text('About'),
            subtitle: Text('Manipuri Smart Calendar v1.0'),
          ),
        ],
      ),
    );
  }
}
