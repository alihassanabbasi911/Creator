/// Route names for CreatorAI navigation.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String home = '/home';
  static const String projects = '/projects';
  static const String createProject = '/projects/new';
  static const String projectDetails = '/projects/:id';
  static const String scriptGenerator = '/script-generator';
  static const String captionGenerator = '/caption-generator';
  static const String upload = '/upload';
  static const String editor = '/editor/:id';
  static const String preview = '/preview/:id';
  static const String exportScreen = '/export/:id';
  static const String templates = '/templates';
  static const String profile = '/profile';
  static const String settings = '/settings';
}