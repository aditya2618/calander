import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:manipuri_calendar/core/theme/app_theme.dart';
import 'package:manipuri_calendar/core/theme/app_theme.dart';
import 'package:manipuri_calendar/features/calendar/presentation/calendar_screen.dart';
import 'package:manipuri_calendar/features/calendar/data/event_model.dart';
import 'package:manipuri_calendar/features/notifications/notification_service.dart';
import 'package:manipuri_calendar/features/settings/presentation/settings_provider.dart';
import 'package:manipuri_calendar/features/settings/presentation/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Local Storage
  await Hive.initFlutter();
  Hive.registerAdapter(EventModelAdapter());
  // TODO: Open boxes here
  
  // Initialize Notification Service
  final notificationService = NotificationService();
  await notificationService.init();

  runApp(
    const ProviderScope(
      child: ManipuriCalendarApp(),
    ),
  );
}

class ManipuriCalendarApp extends ConsumerWidget {
  const ManipuriCalendarApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeStateProvider);
    final themeMode = ref.watch(themeStateProvider);

    return MaterialApp(
      title: 'Manipuri Smart Calendar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      locale: locale,
      home: const CalendarScreen(),
    );
  }
}
