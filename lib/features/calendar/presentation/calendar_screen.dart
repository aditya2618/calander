import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:manipuri_calendar/features/calendar/presentation/calendar_provider.dart';
import 'package:manipuri_calendar/features/calendar/presentation/add_event_screen.dart';
import 'package:manipuri_calendar/features/cultural/logic/manipuri_calendar_engine.dart';
import 'package:manipuri_calendar/features/calendar/domain/calendar_date.dart';
import 'package:manipuri_calendar/features/calendar/data/event_repository.dart';
import 'package:manipuri_calendar/features/notifications/notification_service.dart';
import 'package:manipuri_calendar/features/settings/presentation/settings_screen.dart';
import 'package:manipuri_calendar/features/settings/presentation/settings_provider.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  Widget build(BuildContext context) {
    final focusedDay = ref.watch(calendarStateProvider);
    final selectedDay = ref.watch(selectedDayProvider);
    final eventsMapAsync = ref.watch(eventsMapProvider);
    final selectedDayEventsAsync = ref.watch(dailyEventsProvider(selectedDay ?? DateTime.now()));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manipuri Calendar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              ref.read(calendarStateProvider.notifier).setFocusedDay(DateTime.now());
              ref.read(selectedDayProvider.notifier).selectDay(DateTime.now());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          eventsMapAsync.when(
            data: (eventsMap) {
              return TableCalendar(
                calendarFormat: _calendarFormat,
                onFormatChanged: (format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                },
                firstDay: DateTime.utc(2024, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: focusedDay,
                selectedDayPredicate: (day) => isSameDay(selectedDay, day),
                eventLoader: (day) {
                  final k = DateTime(day.year, day.month, day.day);
                  return eventsMap[k] ?? [];
                },
                onDaySelected: (selected, focused) {
                  ref.read(selectedDayProvider.notifier).selectDay(selected);
                  ref.read(calendarStateProvider.notifier).setFocusedDay(focused);
                },
                onPageChanged: (focused) {
                  ref.read(calendarStateProvider.notifier).setFocusedDay(focused);
                },
                calendarStyle: const CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: true,
                  titleCentered: true,
                  formatButtonShowsNext: false,
                ),
                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, focusedDay) {
                    final languageCode = ref.watch(localeStateProvider).languageCode;
                    final manipuriInfo = ManipuriCalendarEngine.getDayInfo(day, languageCode: languageCode);
                    return _buildCalendarCell(day, manipuriInfo);
                  },
                  selectedBuilder: (context, day, focusedDay) {
                    final languageCode = ref.watch(localeStateProvider).languageCode;
                    final manipuriInfo = ManipuriCalendarEngine.getDayInfo(day, languageCode: languageCode);
                    return _buildCalendarCell(day, manipuriInfo, isSelected: true);
                  },
                  todayBuilder: (context, day, focusedDay) {
                    final languageCode = ref.watch(localeStateProvider).languageCode;
                    final manipuriInfo = ManipuriCalendarEngine.getDayInfo(day, languageCode: languageCode);
                    return _buildCalendarCell(day, manipuriInfo, isToday: true);
                  },
                  markerBuilder: (context, day, events) {
                    if (events.isEmpty) return null;
                    return Positioned(
                      right: 1,
                      bottom: 1,
                      child: _buildEventsMarker(events.length),
                    );
                  },
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),
          const Divider(),
          // Cultural Info Header for Selected Day
          if (selectedDay != null) ...[
            _buildCulturalHeader(selectedDay, ref),
            const Divider(),
          ],
          Expanded(
            child: selectedDayEventsAsync.when(
              data: (events) {
                if (events.isEmpty) {
                  return const Center(
                    child: Text('No events for this day', style: TextStyle(color: Colors.grey)),
                  );
                }
                return ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (context, index) {
                    final event = events[index];
                    return ListTile(
                      title: Text(event.title),
                      subtitle: Text(event.description),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.grey),
                        onPressed: () async {
                           final repository = EventRepository();
                           await repository.deleteEvent(event.id);
                           
                           // Cancel notification
                           await NotificationService().cancelNotification(event.hashCode);
                           
                           // Refresh logic
                           ref.invalidate(dailyEventsProvider(selectedDay ?? DateTime.now()));
                           ref.invalidate(eventsMapProvider);
                        },
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error loading events: $err')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEventScreen(selectedDate: selectedDay ?? DateTime.now()),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCalendarCell(DateTime day, ManipuriDate info, {bool isSelected = false, bool isToday = false}) {
    return Container(
      margin: const EdgeInsets.all(4.0),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? Colors.deepPurple : (isToday ? Colors.deepPurple.withOpacity(0.3) : null),
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(8),
        border: info.isThaban ? Border.all(color: Colors.orange, width: 2) : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${day.day}',
            style: TextStyle(
              color: isSelected ? Colors.white : (info.isThaban ? Colors.orange[800] : null),
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            info.manipuriDayName!.substring(0, 3), // Short name
            style: TextStyle(
              fontSize: 8,
              color: isSelected ? Colors.white70 : Colors.grey,
            ),
          ),
          // Lunar Date Display
          Text(
            '${info.lunarMonth} ${info.lunarDay}', 
            style: TextStyle(
              fontSize: 7, 
              color: isSelected ? Colors.white70 : Colors.teal
            ),
            overflow: TextOverflow.ellipsis,
          ),
          if (info.festivalName != null)
             Icon(Icons.star, size: 8, color: isSelected ? Colors.yellow : Colors.red),
        ],
      ),
    );
  }

  Widget _buildEventsMarker(int count) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue,
      ),
      width: 12.0,
      height: 12.0,
      child: Center(
        child: Text(
          '$count',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 8.0,
          ),
        ),
      ),
    );
  }

  Widget _buildCulturalHeader(DateTime day, WidgetRef ref) {
    final languageCode = ref.watch(localeStateProvider).languageCode;
    final info = ManipuriCalendarEngine.getDayInfo(day, languageCode: languageCode);
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.deepPurple.shade50,
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Colors.deepPurple),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${info.manipuriDayName}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${info.lunarMonth} ${info.lunarDay}',
                style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
              ),
              if (info.isThaban)
                const Text(
                  'Thaban (Restricted)',
                  style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                ),
              if (info.festivalName != null)
                Text(
                  'Festival: ${info.festivalName}',
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
