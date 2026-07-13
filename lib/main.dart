import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/providers.dart';
import 'features/shared/shell.dart';
import 'features/splash/splash_screen.dart';
import 'features/welcome/welcome_screen.dart';
import 'features/home/home_screen.dart';
import 'features/projects/projects_screen.dart';
import 'features/create_project/create_project_screen.dart';
import 'features/project_details/project_details_screen.dart';
import 'features/script_generator/script_generator_screen.dart';
import 'features/caption_generator/caption_generator_screen.dart';
import 'features/upload/upload_screen.dart';
import 'features/editor/editor_screen.dart';
import 'features/preview/preview_screen.dart';
import 'features/export/export_screen.dart';
import 'features/templates/templates_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/settings/settings_screen.dart';

void main() {
  runApp(const ProviderScope(child: CreatorAIApp())); 
}

/// Root application widget
class CreatorAIApp extends ConsumerWidget {
  const CreatorAIApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'CreatorAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: _router,
    );
  }
}

/// GoRouter configuration with smooth page transitions
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    // Splash
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    // Welcome
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    // Shell route for main navigation
    ShellRoute(
      builder: (context, state, child) => NavigationShell(child: child),
      routes: [
        // Home
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => _buildPage(
            context,
            state,
            const HomeScreen(),
          ),
        ),
        // Projects
        GoRoute(
          path: '/projects',
          pageBuilder: (context, state) => _buildPage(
            context,
            state,
            const ProjectsScreen(),
          ),
        ),
        // Templates
        GoRoute(
          path: '/templates',
          pageBuilder: (context, state) => _buildPage(
            context,
            state,
            const TemplatesScreen(),
          ),
        ),
        // Profile
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => _buildPage(
            context,
            state,
            const ProfileScreen(),
          ),
        ),
      ],
    ),
    // Create Project (no shell)
    GoRoute(
      path: '/projects/new',
      pageBuilder: (context, state) => _buildPage(
        context,
        state,
        const CreateProjectScreen(),
      ),
    ),
    // Project Details
    GoRoute(
      path: '/projects/:id',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return _buildPage(
          context,
          state,
          ProjectDetailsScreen(projectId: id),
        );
      },
    ),
    // Script Generator
    GoRoute(
      path: '/script-generator',
      pageBuilder: (context, state) => _buildPage(
        context,
        state,
        const ScriptGeneratorScreen(),
      ),
    ),
    // Caption Generator
    GoRoute(
      path: '/caption-generator',
      pageBuilder: (context, state) => _buildPage(
        context,
        state,
        const CaptionGeneratorScreen(),
      ),
    ),
    // Upload
    GoRoute(
      path: '/upload',
      pageBuilder: (context, state) => _buildPage(
        context,
        state,
        const UploadScreen(),
      ),
    ),
    // AI Editor
    GoRoute(
      path: '/editor/:id',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return _buildPage(
          context,
          state,
          EditorScreen(projectId: id),
        );
      },
    ),
    // Preview
    GoRoute(
      path: '/preview/:id',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return _buildPage(
          context,
          state,
          PreviewScreen(projectId: id),
        );
      },
    ),
    // Export
    GoRoute(
      path: '/export/:id',
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return _buildPage(
          context,
          state,
          ExportScreen(projectId: id),
        );
      },
    ),
    // Settings
    GoRoute(
      path: '/settings',
      pageBuilder: (context, state) => _buildPage(
        context,
        state,
        const SettingsScreen(),
      ),
    ),
  ],
);

/// Helper to build a custom page transition
CustomTransitionPage _buildPage<T>(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 350),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(begin: const Offset(0.03, 0.0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic));
      final fadeTween = Tween(begin: 0.9, end: 1.0);
      return SlideTransition(
        position: animation.drive(tween),
        child: FadeTransition(
          opacity: animation.drive(fadeTween),
          child: child,
        ),
      );
    },
  );
}