/// Project status enum
enum ProjectStatus { draft, inProgress, completed, exported }

/// Data model for a video project
class Project {
  final String id;
  final String title;
  final String? description;
  final String thumbnailUrl;
  final String duration;
  final ProjectStatus status;
  final DateTime lastEdited;
  final String category;
  final String aspectRatio;

  const Project({
    required this.id,
    required this.title,
    this.description,
    required this.thumbnailUrl,
    required this.duration,
    required this.status,
    required this.lastEdited,
    required this.category,
    required this.aspectRatio,
  });

  /// Returns a display-friendly status string
  String get statusText {
    switch (status) {
      case ProjectStatus.draft:
        return 'Draft';
      case ProjectStatus.inProgress:
        return 'In Progress';
      case ProjectStatus.completed:
        return 'Completed';
      case ProjectStatus.exported:
        return 'Exported';
    }
  }

  /// Returns a color based on status
  int get statusColor {
    switch (status) {
      case ProjectStatus.draft:
        return 0xFFB2BEC3;
      case ProjectStatus.inProgress:
        return 0xFFFDCB6E;
      case ProjectStatus.completed:
        return 0xFF00B894;
      case ProjectStatus.exported:
        return 0xFF6C5CE7;
    }
  }
}

/// Dummy project data
final List<Project> dummyProjects = [
  Project(
    id: '1',
    title: 'Flutter Tutorial',
    description: 'A quick tutorial on Flutter widgets',
    thumbnailUrl: '',
    duration: '0:35',
    status: ProjectStatus.draft,
    lastEdited: DateTime(2025, 1, 15),
    category: 'Education',
    aspectRatio: '9:16',
  ),
  Project(
    id: '2',
    title: 'Product Launch Reel',
    description: 'New product reveal video',
    thumbnailUrl: '',
    duration: '1:00',
    status: ProjectStatus.inProgress,
    lastEdited: DateTime(2025, 1, 14),
    category: 'Business',
    aspectRatio: '9:16',
  ),
  Project(
    id: '3',
    title: 'Comedy Skit',
    description: 'Funny office moments compilation',
    thumbnailUrl: '',
    duration: '0:45',
    status: ProjectStatus.completed,
    lastEdited: DateTime(2025, 1, 13),
    category: 'Comedy',
    aspectRatio: '9:16',
  ),
  Project(
    id: '4',
    title: 'Gaming Highlights',
    description: 'Best gaming moments of the week',
    thumbnailUrl: '',
    duration: '0:58',
    status: ProjectStatus.exported,
    lastEdited: DateTime(2025, 1, 12),
    category: 'Gaming',
    aspectRatio: '9:16',
  ),
  Project(
    id: '5',
    title: 'Morning Motivation',
    description: 'Daily motivation reel',
    thumbnailUrl: '',
    duration: '0:30',
    status: ProjectStatus.draft,
    lastEdited: DateTime(2025, 1, 11),
    category: 'Motivation',
    aspectRatio: '9:16',
  ),
  Project(
    id: '6',
    title: 'Tech Review',
    description: 'Latest gadget unboxing',
    thumbnailUrl: '',
    duration: '1:20',
    status: ProjectStatus.inProgress,
    lastEdited: DateTime(2025, 1, 10),
    category: 'Technology',
    aspectRatio: '16:9',
  ),
];
