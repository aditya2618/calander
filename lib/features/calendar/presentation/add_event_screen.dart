import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:manipuri_calendar/features/calendar/data/event_model.dart';
import 'package:manipuri_calendar/features/calendar/data/event_repository.dart';
import 'package:manipuri_calendar/features/calendar/presentation/calendar_provider.dart';
import 'package:manipuri_calendar/features/cultural/logic/manipuri_calendar_engine.dart';
import 'package:manipuri_calendar/features/notifications/notification_service.dart';
import 'package:manipuri_calendar/features/settings/presentation/settings_provider.dart';

class AddEventScreen extends ConsumerStatefulWidget {
  final DateTime selectedDate;

  const AddEventScreen({super.key, required this.selectedDate});

  @override
  ConsumerState<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends ConsumerState<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  late DateTime _startDate;
  late DateTime _endDate;
  bool _isAllDay = false;

  @override
  void initState() {
    super.initState();
    _startDate = widget.selectedDate;
    _endDate = widget.selectedDate.add(const Duration(hours: 1));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _saveEvent() async {
    if (_formKey.currentState!.validate()) {
      final newEvent = EventModel(
        id: const Uuid().v4(),
        title: _titleController.text,
        description: _descriptionController.text,
        startTime: _startDate,
        endTime: _endDate,
        isAllDay: _isAllDay,
        location: _locationController.text,
      );

      final repository = EventRepository();
      await repository.addEvent(newEvent);

      // Schedule Notification (10 mins before)
      final notificationTime = newEvent.startTime.subtract(const Duration(minutes: 10));
      if (notificationTime.isAfter(DateTime.now())) {
        await NotificationService().scheduleNotification(
          id: newEvent.hashCode,
          title: 'Upcoming Event: ${newEvent.title}',
          body: newEvent.description.isNotEmpty ? newEvent.description : 'Starting in 10 minutes',
          scheduledTime: notificationTime,
        );
      }
      
      // Refresh the list and the calendar markers
      ref.invalidate(dailyEventsProvider(widget.selectedDate));
      ref.invalidate(eventsMapProvider);
      
      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageCode = ref.watch(localeStateProvider).languageCode;
    final manipuriInfo = ManipuriCalendarEngine.getDayInfo(_startDate, languageCode: languageCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(languageCode == 'mni' ? 'ꯊꯧꯔꯝ ꯍꯥꯞꯆꯤꯟꯕ' : 'Add Event'), // Mock translation
        actions: [
          TextButton(
            onPressed: _saveEvent,
            child: Text(languageCode == 'mni' ? 'ꯁꯦꯚ' : 'Save'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              if (manipuriInfo.isThaban)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    border: Border.all(color: Colors.orange),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              languageCode == 'mni' ? 'ꯆꯦꯛꯁꯤꯟꯋꯥ' : 'Cultural Notice',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
                            ),
                            Text(
                              languageCode == 'mni' 
                                  ? 'ꯉꯁꯤ ꯑꯁꯤ ꯊꯥꯕꯜꯅꯤ, ꯊꯧꯔꯝ ꯄꯥꯡꯊꯣꯛꯄꯗ ꯆꯦꯛꯁꯤꯟꯕꯤꯌꯨ꯫' 
                                  : 'This day is traditionally observed as Thāban. Avoid major rituals if possible.',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('All-day'),
                value: _isAllDay,
                onChanged: (value) {
                  setState(() {
                    _isAllDay = value;
                  });
                },
              ),
              const SizedBox(height: 16),
               // Simple Date Pickers for prototype
               ListTile(
                title: Text('Starts: ${_startDate.toLocal()}'),
                onTap: () async {
                   final picked = await showDatePicker(
                    context: context,
                    initialDate: _startDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() {
                      _startDate = DateTime(picked.year, picked.month, picked.day, _startDate.hour, _startDate.minute);
                    });
                  }
                },
              ),
              ListTile(
                title: Text('Ends: ${_endDate.toLocal()}'),
                 onTap: () async {
                   final picked = await showDatePicker(
                    context: context,
                    initialDate: _endDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (picked != null) {
                    setState(() {
                      _endDate = DateTime(picked.year, picked.month, picked.day, _endDate.hour, _endDate.minute);
                    });
                  }
                },
              ),
               const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location', icon: Icon(Icons.location_on_outlined)),
              ),
               const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description', icon: Icon(Icons.notes)),
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
