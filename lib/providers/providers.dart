import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for theme mode (light/dark).
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(),
);

/// Notifier for managing theme mode changes.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system);

  /// Toggle between light and dark mode
  void toggleTheme() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  /// Set a specific theme mode
  void setTheme(ThemeMode mode) {
    state = mode;
  }
}

/// Provider for current navigation index
final navigationIndexProvider = StateProvider<int>((ref) => 0);

/// Provider for search query
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Provider for project filter
final projectFilterProvider = StateProvider<String>((ref) => 'All');

/// Provider for template category filter
final templateCategoryProvider = StateProvider<String>((ref) => 'All');

/// Provider for export resolution
final exportResolutionProvider = StateProvider<String>((ref) => '1080p');

/// Provider for export FPS
final exportFpsProvider = StateProvider<String>((ref) => '30');

/// Provider for export quality
final exportQualityProvider = StateProvider<double>((ref) => 0.8);

/// Provider for script generation loading state
final isGeneratingScriptProvider = StateProvider<bool>((ref) => false);

/// Provider for caption generation loading state
final isGeneratingCaptionProvider = StateProvider<bool>((ref) => false);

/// Provider for export loading state
final isExportingProvider = StateProvider<bool>((ref) => false);

/// Provider for selected script length
final scriptLengthProvider = StateProvider<String>((ref) => 'Medium (60 words)');

/// Provider for selected script tone
final scriptToneProvider = StateProvider<String>((ref) => 'Professional');

/// Provider for selected script audience
final scriptAudienceProvider = StateProvider<String>((ref) => 'General');

/// Provider for script output
final scriptOutputProvider = StateProvider<String>((ref) => '');

/// Provider for caption output
final captionOutputProvider = StateProvider<String>((ref) => '');