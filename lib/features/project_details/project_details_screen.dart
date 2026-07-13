import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../widgets/widgets.dart';

/// Screen showing full details for a single project with script, captions,
/// assets, and action buttons.
class ProjectDetailsScreen extends ConsumerWidget {
  final String projectId;

  const ProjectDetailsScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Locate project from dummy data
    final project = dummyProjects.where((p) => p.id == projectId).firstOrNull;

    if (project == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Project Not Found')),
        body: Center(
          child: ActionButton(
            label: 'Go Back',
            variant: ActionButtonVariant.primary,
            onPressed: () => context.go('/projects'),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => context.go('/projects'),
        ),
        title: Text(project.title),
        centerTitle: false,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              // TODO: Handle menu actions (rename, delete, duplicate, share)
              switch (value) {
                case 'rename':
                  break;
                case 'duplicate':
                  break;
                case 'delete':
                  break;
                case 'share':
                  break;
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'rename', child: Text('Rename')),
              const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
              const PopupMenuItem(value: 'share', child: Text('Share')),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      // Floating edit button
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/editor/$projectId'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.edit_rounded),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Thumbnail placeholder ---
            _ThumbnailPlaceholder(isDark: isDark),
            const SizedBox(height: 20),

            // --- Stat cards row ---
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.timer,
                    value: project.duration,
                    label: 'Duration',
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: StatCard(
                    icon: Icons.aspect_ratio,
                    value: project.aspectRatio,
                    label: 'Ratio',
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: StatCard(
                    icon: Icons.category,
                    value: project.category,
                    label: 'Category',
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // --- Script Section ---
            _SectionHeader(
              title: 'Script',
              trailing: IconButton(
                icon: Icon(
                  Icons.edit_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
                tooltip: 'Edit script',
                onPressed: () {
                  // TODO: Navigate to script editor
                },
              ),
            ),
            const SizedBox(height: AppConstants.spacingXs),
            _ScriptPreview(isDark: isDark),
            const SizedBox(height: 20),

            // --- Captions Section ---
            _SectionHeader(
              title: 'Captions',
              trailing: TextButton(
                onPressed: () {
                  // TODO: Regenerate caption via AI
                },
                child: const Text(
                  'Regenerate',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingXs),
            _CaptionPreview(isDark: isDark),
            const SizedBox(height: 20),

            // --- Assets Section ---
            const _SectionHeader(title: 'Assets'),
            const SizedBox(height: AppConstants.spacingXs),
            _AssetsRow(isDark: isDark),
            const SizedBox(height: 28),

            // --- Action buttons ---
            _ActionButtons(projectId: projectId),
            const SizedBox(height: AppConstants.spacingXl),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

/// Full-width thumbnail placeholder with gradient and centered play icon.
class _ThumbnailPlaceholder extends StatelessWidget {
  final bool isDark;
  const _ThumbnailPlaceholder({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        gradient: AppColors.cardGradient,
      ),
      child: Center(
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.play_arrow_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
      ),
    );
  }
}

/// Section header with optional trailing widget.
class _SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const _SectionHeader({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Script preview container showing first 100 chars + "Read more...".
class _ScriptPreview extends StatelessWidget {
  final bool isDark;
  const _ScriptPreview({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final displayText = dummyScriptContent.length > 100
        ? '${dummyScriptContent.substring(0, 100)}Read more...'
        : dummyScriptContent;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
        ),
      ),
    );
  }
}

/// Caption preview showing the dummy caption title.
class _CaptionPreview extends StatelessWidget {
  final bool isDark;
  const _CaptionPreview({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.subtitles_outlined,
            size: 20,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppConstants.spacingSm),
          Expanded(
            child: Text(
              dummyCaption.title,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Row of 3 small placeholder asset containers plus an add button.
class _AssetsRow extends StatelessWidget {
  final bool isDark;
  const _AssetsRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _AssetPlaceholder(isDark: isDark),
        const SizedBox(width: AppConstants.spacingSm),
        _AssetPlaceholder(isDark: isDark),
        const SizedBox(width: AppConstants.spacingSm),
        _AssetPlaceholder(isDark: isDark),
        const SizedBox(width: AppConstants.spacingSm),
        // Add button
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            border: Border.all(
              color: isDark
                  ? AppColors.borderDark
                  : AppColors.borderLight.withOpacity(0.8),
              width: 1.5,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
          child: IconButton(
            icon: Icon(
              Icons.add_rounded,
              color: AppColors.primary,
            ),
            tooltip: 'Add asset',
            onPressed: () {
              // TODO: Open file / asset picker
            },
          ),
        ),
      ],
    );
  }
}

/// Single small 80×80 gradient placeholder for an asset thumbnail.
class _AssetPlaceholder extends StatelessWidget {
  final bool isDark;
  const _AssetPlaceholder({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        gradient: AppColors.shimmerGradient,
      ),
      child: Center(
        child: Icon(
          Icons.image_outlined,
          size: 28,
          color: isDark
              ? AppColors.textTertiaryDark
              : AppColors.textTertiaryLight,
        ),
      ),
    );
  }
}

/// Action buttons row using Wrap for responsive layout.
class _ActionButtons extends StatelessWidget {
  final String projectId;
  const _ActionButtons({required this.projectId});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppConstants.spacingSm,
      runSpacing: AppConstants.spacingSm,
      children: [
        // TODO: Generate Script – integrate with AI script generation API
        ActionButton(
          label: 'Generate Script',
          icon: Icons.auto_stories,
          variant: ActionButtonVariant.secondary,
          onPressed: () {
            // TODO: Navigate to script generation screen
          },
        ),
        // TODO: Upload Clips – integrate with file picker
        ActionButton(
          label: 'Upload Clips',
          icon: Icons.cloud_upload,
          variant: ActionButtonVariant.secondary,
          onPressed: () {
            // TODO: Open file picker
          },
        ),
        // TODO: Generate Thumbnail – integrate with AI thumbnail generation API
        ActionButton(
          label: 'Generate Thumbnail',
          icon: Icons.image,
          variant: ActionButtonVariant.secondary,
          onPressed: () {
            // TODO: Trigger AI thumbnail generation
          },
        ),
        ActionButton(
          label: 'Export',
          icon: Icons.download,
          variant: ActionButtonVariant.primary,
          onPressed: () => context.push('/export/$projectId'),
        ),
      ],
    );
  }
}