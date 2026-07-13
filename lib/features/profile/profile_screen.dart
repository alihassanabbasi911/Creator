import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/widgets.dart';
import '../../viewmodels/viewmodels.dart';

/// User profile screen.
/// Displays user info, statistics, quick actions, and recent activity.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final profile = ref.watch(profileViewModelProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),

            // ── Profile Header ──────────────────────────────────────────
            _buildProfileHeader(context, profile, isDark),

            const SizedBox(height: AppConstants.spacingLg),

            // ── Statistics Row ─────────────────────────────────────────
            _buildStatisticsRow(isDark),

            const SizedBox(height: AppConstants.spacingLg),

            // ── Quick Actions ──────────────────────────────────────────
            _buildSectionTitle(context, 'Quick Actions', isDark),
            const SizedBox(height: 12),
            _buildQuickActions(isDark),

            const SizedBox(height: AppConstants.spacingLg),

            // ── Recent Activity ────────────────────────────────────────
            _buildSectionTitle(context, 'Recent Activity', isDark),
            const SizedBox(height: 12),
            _buildRecentActivity(isDark),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    Map<String, dynamic> profile,
    bool isDark,
  ) {
    return Column(
      children: [
        // Avatar with gradient border
        Container(
          width: 88,
          height: 88,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? AppColors.surfaceVariantDark
                  : AppColors.surfaceVariantLight,
            ),
            child: const Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profile['name'] as String,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          profile['email'] as String,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Member since ${profile['memberSince'] as String}',
          style: TextStyle(
            fontSize: 12,
            color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
          ),
        ),
        const SizedBox(height: 16),
        // Edit Profile button
        OutlinedButton(
          onPressed: () {
            // TODO: Integrate user profile editing
          },
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            side: BorderSide(
              color: AppColors.primary.withOpacity(0.4),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            ),
          ),
          child: Text(
            'Edit Profile',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatisticsRow(bool isDark) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.folder,
            value: '24',
            label: 'Projects',
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.download_done,
            value: '18',
            label: 'Exports',
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.favorite,
            value: '42',
            label: 'Favorites',
            color: AppColors.error,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(bool isDark) {
    return Column(
      children: [
        AIToolCard(
          icon: Icons.video_library,
          title: 'My Exports',
          subtitle: 'View and manage exported videos',
          color: AppColors.primary,
          onTap: () {
            // TODO: Navigate to exports list
          },
        ),
        const SizedBox(height: 12),
        AIToolCard(
          icon: Icons.bookmark,
          title: 'Favorites',
          subtitle: 'Your saved templates and projects',
          color: AppColors.accent,
          onTap: () {
            // TODO: Navigate to favorites list
          },
        ),
      ],
    );
  }

  Widget _buildRecentActivity(bool isDark) {
    final activities = [
      _Activity(
        icon: Icons.download,
        title: "Exported 'Product Launch Reel'",
        timeAgo: '2 hours ago',
        color: AppColors.primary,
      ),
      _Activity(
        icon: Icons.edit,
        title: "Edited 'Flutter Tutorial'",
        timeAgo: '5 hours ago',
        color: AppColors.accent,
      ),
      _Activity(
        icon: Icons.add,
        title: "Created 'Comedy Skit'",
        timeAgo: 'Yesterday',
        color: AppColors.success,
      ),
      _Activity(
        icon: Icons.star,
        title: "Added 'Meme Format' to favorites",
        timeAgo: '2 days ago',
        color: AppColors.warning,
      ),
    ];

    return Column(
      children: activities.map((activity) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: _ActivityTile(activity: activity, isDark: isDark),
        );
      }).toList(),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

/// Data class for recent activity items.
class _Activity {
  final IconData icon;
  final String title;
  final String timeAgo;
  final Color color;

  const _Activity({
    required this.icon,
    required this.title,
    required this.timeAgo,
    required this.color,
  });
}

/// A single activity list tile.
class _ActivityTile extends StatelessWidget {
  final _Activity activity;
  final bool isDark;

  const _ActivityTile({required this.activity, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        color: Colors.transparent,
      ),
      child: Row(
        children: [
          // Leading icon container
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: activity.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(AppConstants.radiusSm),
            ),
            child: Icon(
              activity.icon,
              size: 20,
              color: activity.color,
            ),
          ),
          const SizedBox(width: 14),
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  activity.timeAgo,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? AppColors.textTertiaryDark
                        : AppColors.textTertiaryLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}