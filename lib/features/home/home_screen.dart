import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';

/// Home dashboard screen.
/// Displays greeting, search, quick actions, AI tools, recent projects,
/// and popular templates in a scrollable layout.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final searchQuery = ref.watch(searchQueryProvider);
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryTextColor = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;
    final sectionTitleColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text(
          AppConstants.appName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: textColor,
            ),
            onPressed: () {
              // TODO: Navigate to notifications screen
            },
          ),
          const SizedBox(width: AppConstants.spacingXs),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Greeting ──────────────────────────────────────────
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              'Good Morning, Alex \u{1F44B}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingXs),
            Text(
              'What would you like to create today?',
              style: TextStyle(
                fontSize: 15,
                color: secondaryTextColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // ── Search ────────────────────────────────────────────
            AppSearchBar(
              hintText: 'Search projects, templates, tools...',
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
            ),
            const SizedBox(height: 28),

            // ── Quick Actions ─────────────────────────────────────
            Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: sectionTitleColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.0,
              children: [
                FeatureCard(
                  icon: Icons.auto_stories,
                  title: 'Generate Script',
                  description: 'AI-written scripts for your videos',
                  color: AppColors.primary,
                  onTap: () => context.push('/script-generator'),
                ),
                FeatureCard(
                  icon: Icons.closed_caption,
                  title: 'Generate Caption',
                  description: 'Engaging captions & hashtags',
                  color: AppColors.accent,
                  onTap: () => context.push('/caption-generator'),
                ),
                FeatureCard(
                  icon: Icons.cloud_upload_outlined,
                  title: 'Upload Video',
                  description: 'Upload and enhance clips',
                  color: AppColors.info,
                  onTap: () => context.push('/upload'),
                ),
                FeatureCard(
                  icon: Icons.add_to_photos,
                  title: 'Create Project',
                  description: 'Start from scratch',
                  color: AppColors.success,
                  onTap: () => context.push('/projects/new'),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // ── AI Tools ──────────────────────────────────────────
            Text(
              'AI Tools',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: sectionTitleColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            AIToolCard(
              icon: Icons.auto_stories,
              title: 'Script Writer',
              subtitle: 'Generate engaging video scripts with AI',
              color: AppColors.primary,
              onTap: () => context.push('/script-generator'),
            ),
            const SizedBox(height: 12),
            AIToolCard(
              icon: Icons.closed_caption,
              title: 'Smart Captions',
              subtitle: 'Auto-generate captions and hashtags',
              color: AppColors.accent,
              onTap: () => context.push('/caption-generator'),
            ),
            const SizedBox(height: 28),

            // ── Recent Projects ───────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Projects',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: sectionTitleColor,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full projects list
                    context.push('/projects');
                  },
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SizedBox(
              height: 240,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: dummyProjects.length >= 4
                    ? 4
                    : dummyProjects.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final project = dummyProjects[index];
                  return SizedBox(
                    width: 180,
                    child: ProjectCard(
                      project: project,
                      onTap: () =>
                          context.push('/projects/${project.id}'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 28),

            // ── Popular Templates ─────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Popular Templates',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: sectionTitleColor,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full templates gallery
                    context.push('/templates');
                  },
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingMd),
            SizedBox(
              height: 210,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: dummyTemplates.length >= 4
                    ? 4
                    : dummyTemplates.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final template = dummyTemplates[index];
                  return SizedBox(
                    width: 160,
                    child: TemplateCard(
                      template: template,
                      onTap: () {
                        // TODO: Navigate to template detail / use template
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppConstants.spacingXl),
          ],
        ),
      ),
    );
  }
}