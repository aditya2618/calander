import 'package:hive/hive.dart';
import 'package:manipuri_calendar/features/calendar/data/event_model.dart';

class EventRepository {
  static const String boxName = 'eventsBox';

  Future<Box<EventModel>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<EventModel>(boxName);
    }
    return await Hive.openBox<EventModel>(boxName);
  }

  Future<void> addEvent(EventModel event) async {
    final box = await _openBox();
    await box.put(event.id, event);
  }

  Future<void> updateEvent(EventModel event) async {
    final box = await _openBox();
    await box.put(event.id, event);
  }

  Future<void> deleteEvent(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  Future<List<EventModel>> getEventsForDay(DateTime day) async {
    final box = await _openBox();
    // Simple filter for now. In production, use optimized queries or keys.
    return box.values.where((event) {
      return isSameDay(event.startTime, day);
    }).toList();
  }
  
  // Helper from table_calendar
  bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) {
      return false;
    }
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
