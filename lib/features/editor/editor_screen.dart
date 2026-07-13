import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../widgets/widgets.dart';

/// AI Video Editor screen with preview, tools, and timeline.
class EditorScreen extends ConsumerStatefulWidget {
  final String projectId;

  const EditorScreen({super.key, required this.projectId});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen> {
  int _selectedToolIndex = 0;
  bool _isPlaying = false;

  /// Maps string icon names from AppConstants to Material IconData.
  static const Map<String, IconData> _iconMap = {
    'content_cut': Icons.content_cut,
    'crop': Icons.crop,
    'subtitles': Icons.subtitles,
    'music_note': Icons.music_note,
    'auto_fix_high': Icons.auto_fix_high,
    'animation': Icons.animation,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('AI Editor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: () => context.push('/preview/${widget.projectId}'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Preview Placeholder
          Expanded(
            flex: 4,
            child: _buildVideoPreview(context, isDark),
          ),

          // Editing Tools
          _buildEditingTools(context, isDark),

          const SizedBox(height: 16),

          // Play Controls
          _buildPlayControls(context, isDark),

          const SizedBox(height: 12),

          // Timeline
          _buildTimeline(context, isDark),

          const SizedBox(height: 16),

          // Bottom Action Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: ActionButton(
                    label: 'Preview',
                    variant: ActionButtonVariant.secondary,
                    onPressed: () =>
                        context.push('/preview/${widget.projectId}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ActionButton(
                    label: 'Export',
                    icon: Icons.upload,
                    variant: ActionButtonVariant.primary,
                    onPressed: () =>
                        context.push('/export/${widget.projectId}'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Video preview placeholder with dark gradient and play button overlay.
  Widget _buildVideoPreview(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.grey, Color(0xFF424242)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Play Button
          Center(
            child: GestureDetector(
              onTap: () => setState(() => _isPlaying = !_isPlaying),
              child: Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.15),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 32,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // AI Enhanced Badge
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                'AI Enhanced',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // Time Indicators
          Positioned(
            bottom: 12,
            left: 16,
            child: Text(
              '0:00',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 16,
            child: Text(
              '0:35',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Horizontal scrollable editing tools row.
  // TODO: Implement Trim
  // TODO: Implement Crop
  // TODO: Implement Subtitles
  // TODO: Implement Audio
  // TODO: Implement Effects
  // TODO: Implement Transitions
  Widget _buildEditingTools(BuildContext context, bool isDark) {
    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: AppConstants.editorTools.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final tool = AppConstants.editorTools[index];
          final isSelected = _selectedToolIndex == index;
          final iconName = tool['icon'] as String;
          final label = tool['label'] as String;
          final icon = _iconMap[iconName] ?? Icons.build;

          return GestureDetector(
            onTap: () => setState(() => _selectedToolIndex = index),
            child: Container(
              width: 64,
              height: 80,
              decoration: BoxDecoration(
                color: isSelected
                    ? (isDark
                        ? AppColors.primary.withOpacity(0.15)
                        : AppColors.primary.withOpacity(0.08))
                    : (isDark
                        ? AppColors.surfaceVariantDark
                        : AppColors.surfaceVariantLight),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : (isDark ? AppColors.borderDark : AppColors.borderLight),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 24,
                    color: isSelected
                        ? AppColors.primary
                        : (isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? AppColors.primary
                          : (isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Play controls row: rewind, play/pause, forward.
  Widget _buildPlayControls(BuildContext context, bool isDark) {
    final iconColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.replay_10),
            color: iconColor,
            onPressed: () {
              // TODO: Implement rewind 10 seconds
            },
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
            color: iconColor,
            iconSize: 32,
            onPressed: () => setState(() => _isPlaying = !_isPlaying),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.forward_10),
            color: iconColor,
            onPressed: () {
              // TODO: Implement forward 10 seconds
            },
          ),
        ],
      ),
    );
  }

  /// Timeline track with dummy clip data.
  Widget _buildTimeline(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TimelineTrack(
        tiles: [
          TimelineTileData(
            label: 'Intro',
            color: AppColors.primary,
            width: 100,
          ),
          TimelineTileData(
            label: 'Main',
            color: AppColors.accent,
            width: 200,
          ),
          TimelineTileData(
            label: 'Outro',
            color: AppColors.success,
            width: 80,
          ),
        ],
      ),
    );
  }
}