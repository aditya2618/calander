import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:manipuri_calendar/features/calendar/data/event_model.dart';
import 'package:manipuri_calendar/features/calendar/data/event_repository.dart';

part 'calendar_provider.g.dart';

@riverpod
class CalendarState extends _$CalendarState {
  @override
  DateTime build() {
    return DateTime.now();
  }

  void setFocusedDay(DateTime date) {
    state = date;
  }
}

@riverpod
class SelectedDay extends _$SelectedDay {
  @override
  DateTime? build() {
    return DateTime.now();
  }

  void selectDay(DateTime date) {
    state = date;
  }
}

@riverpod
Future<List<EventModel>> dailyEvents(DailyEventsRef ref, DateTime day) async {
  final repository = EventRepository();
  return repository.getEventsForDay(day);
}

@riverpod
Stream<BoxEvent> eventsStream(EventsStreamRef ref) {
  final repository = EventRepository();
  return Hive.box<EventModel>(EventRepository.boxName).watch();
}

@riverpod
Future<Map<DateTime, List<EventModel>>> eventsMap(EventsMapRef ref) async {
  // Watch for changes to trigger rebuild
  ref.watch(eventsStreamProvider);
  
  final repository = EventRepository();
  final box = await Hive.openBox<EventModel>(EventRepository.boxName);
  
  final Map<DateTime, List<EventModel>> map = {};
  
  for (var event in box.values) {
    final date = DateTime(event.startTime.year, event.startTime.month, event.startTime.day);
    if (map[date] == null) {
      map[date] = [];
    }
    map[date]!.add(event);
  }
  
  return map;
}

