import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_provider.g.dart';

@riverpod
class LocaleState extends _$LocaleState {
  @override
  Locale build() {
    // Default to Manipuri (or English if preferred)
    // In a real app, load this from Hive/SharedPreferences
    return const Locale('en', 'US'); 
  }

  void toggleLanguage() {
    if (state.languageCode == 'en') {
      state = const Locale('mni', 'IN'); // 'mni' is ISO code for Manipuri
    } else {
      state = const Locale('en', 'US');
    }
  }
}
