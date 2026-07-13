/// User profile model
class UserProfile {
  final String name;
  final String email;
  final String avatarUrl;
  final int totalProjects;
  final int totalExports;
  final int totalFavorites;
  final String memberSince;

  const UserProfile({
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.totalProjects,
    required this.totalExports,
    required this.totalFavorites,
    required this.memberSince,
  });
}

/// Dummy user profile data
const UserProfile dummyUser = UserProfile(
  name: 'Alex Johnson',
  email: 'alex@creatorai.com',
  avatarUrl: '',
  totalProjects: 24,
  totalExports: 18,
  totalFavorites: 42,
  memberSince: 'Jan 2025',
);

/// Export configuration model
class ExportConfig {
  String resolution;
  String fps;
  double quality;

  ExportConfig({
    this.resolution = '1080p',
    this.fps = '30',
    this.quality = 0.8,
  });

  /// Returns estimated file size based on configuration
  String get estimatedSize {
    final baseSize = {'720p': 15, '1080p': 35, '4K': 120};
    final fpsMultiplier = fps == '60' ? 1.5 : 1.0;
    final size = (baseSize[resolution] ?? 35) * quality * fpsMultiplier;
    return '${size.toStringAsFixed(1)} MB';
  }
}