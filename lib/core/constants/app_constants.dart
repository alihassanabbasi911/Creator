/// Application-wide constants for CreatorAI.
class AppConstants {
  // Private constructor
  AppConstants._();

  /// App metadata
  static const String appName = 'CreatorAI';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'AI-Powered Video Studio';

  /// Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  /// Border radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radiusXxl = 24.0;
  static const double radiusFull = 100.0;

  /// Animation durations
  static const Duration animFast = Duration(milliseconds: 150);
  static const Duration animNormal = Duration(milliseconds: 300);
  static const Duration animSlow = Duration(milliseconds: 500);
  static const Duration animVerySlow = Duration(milliseconds: 800);

  /// Splash delay
  static const Duration splashDelay = Duration(seconds: 2);

  /// Aspect ratios
  static const List<String> aspectRatios = ['9:16', '16:9', '1:1', '4:5'];
  static const List<String> durations = ['15s', '30s', '60s', '90s', '120s'];
  static const List<String> resolutions = ['720p', '1080p', '4K'];
  static const List<String> fpsOptions = ['30', '60'];

  /// Categories
  static const List<String> categories = [
    'Education',
    'Business',
    'Comedy',
    'Gaming',
    'Motivation',
    'Technology',
  ];

  /// Tones
  static const List<String> tones = [
    'Professional',
    'Casual',
    'Humorous',
    'Inspirational',
    'Educational',
    'Dramatic',
  ];

  /// Audiences
  static const List<String> audiences = [
    'General',
    'Students',
    'Professionals',
    'Creators',
    'Businesses',
    'Kids',
  ];

  /// Script lengths
  static const List<String> scriptLengths = [
    'Short (30 words)',
    'Medium (60 words)',
    'Long (120 words)',
  ];

  /// Editor tools
  static const List<Map<String, dynamic>> editorTools = [
    {'icon': 'content_cut', 'label': 'Trim'},
    {'icon': 'crop', 'label': 'Crop'},
    {'icon': 'subtitles', 'label': 'Subtitles'},
    {'icon': 'music_note', 'label': 'Audio'},
    {'icon': 'auto_fix_high', 'label': 'Effects'},
    {'icon': 'animation', 'label': 'Transitions'},
  ];
}