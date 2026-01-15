// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dailyEventsHash() => r'5af30a0b0ed348c21543309aa2f836565f8b2177';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [dailyEvents].
@ProviderFor(dailyEvents)
const dailyEventsProvider = DailyEventsFamily();

/// See also [dailyEvents].
class DailyEventsFamily extends Family<AsyncValue<List<EventModel>>> {
  /// See also [dailyEvents].
  const DailyEventsFamily();

  /// See also [dailyEvents].
  DailyEventsProvider call(
    DateTime day,
  ) {
    return DailyEventsProvider(
      day,
    );
  }

  @override
  DailyEventsProvider getProviderOverride(
    covariant DailyEventsProvider provider,
  ) {
    return call(
      provider.day,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'dailyEventsProvider';
}

/// See also [dailyEvents].
class DailyEventsProvider extends AutoDisposeFutureProvider<List<EventModel>> {
  /// See also [dailyEvents].
  DailyEventsProvider(
    DateTime day,
  ) : this._internal(
          (ref) => dailyEvents(
            ref as DailyEventsRef,
            day,
          ),
          from: dailyEventsProvider,
          name: r'dailyEventsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$dailyEventsHash,
          dependencies: DailyEventsFamily._dependencies,
          allTransitiveDependencies:
              DailyEventsFamily._allTransitiveDependencies,
          day: day,
        );

  DailyEventsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.day,
  }) : super.internal();

  final DateTime day;

  @override
  Override overrideWith(
    FutureOr<List<EventModel>> Function(DailyEventsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DailyEventsProvider._internal(
        (ref) => create(ref as DailyEventsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        day: day,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<EventModel>> createElement() {
    return _DailyEventsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DailyEventsProvider && other.day == day;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, day.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DailyEventsRef on AutoDisposeFutureProviderRef<List<EventModel>> {
  /// The parameter `day` of this provider.
  DateTime get day;
}

class _DailyEventsProviderElement
    extends AutoDisposeFutureProviderElement<List<EventModel>>
    with DailyEventsRef {
  _DailyEventsProviderElement(super.provider);

  @override
  DateTime get day => (origin as DailyEventsProvider).day;
}

String _$eventsStreamHash() => r'fb2af623d4c0c8d902bf12fa1a26915792f36025';

/// See also [eventsStream].
@ProviderFor(eventsStream)
final eventsStreamProvider = AutoDisposeStreamProvider<BoxEvent>.internal(
  eventsStream,
  name: r'eventsStreamProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$eventsStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EventsStreamRef = AutoDisposeStreamProviderRef<BoxEvent>;
String _$eventsMapHash() => r'bdda53f1fd6bd4eecfc33690499f85d58a015641';

/// See also [eventsMap].
@ProviderFor(eventsMap)
final eventsMapProvider =
    AutoDisposeFutureProvider<Map<DateTime, List<EventModel>>>.internal(
  eventsMap,
  name: r'eventsMapProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$eventsMapHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EventsMapRef
    = AutoDisposeFutureProviderRef<Map<DateTime, List<EventModel>>>;
String _$calendarStateHash() => r'cbdf672af486ed9f8b1fd13a62034adcde81abf5';

/// See also [CalendarState].
@ProviderFor(CalendarState)
final calendarStateProvider =
    AutoDisposeNotifierProvider<CalendarState, DateTime>.internal(
  CalendarState.new,
  name: r'calendarStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$calendarStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CalendarState = AutoDisposeNotifier<DateTime>;
String _$selectedDayHash() => r'154c19e315a439cc09f8b89d884022ac9e4330fa';

/// See also [SelectedDay].
@ProviderFor(SelectedDay)
final selectedDayProvider =
    AutoDisposeNotifierProvider<SelectedDay, DateTime?>.internal(
  SelectedDay.new,
  name: r'selectedDayProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$selectedDayHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedDay = AutoDisposeNotifier<DateTime?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
