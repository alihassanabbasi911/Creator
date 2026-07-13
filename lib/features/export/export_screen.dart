import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../providers/providers.dart';
import '../../../widgets/widgets.dart';

/// Helper to calculate estimated export file size.
/// TODO: Replace with actual model from lib/models/models.dart once available.
class _ExportConfig {
  final String resolution;
  final String fps;
  final double quality;

  const _ExportConfig({
    required this.resolution,
    required this.fps,
    required this.quality,
  });

  String get estimatedSize {
    // Base size in MB for a 30-second video at 1080p 30fps quality 1.0
    const double baseSize = 50.0;

    // Resolution multiplier
    double resMultiplier;
    switch (resolution) {
      case '720p':
        resMultiplier = 0.5;
        break;
      case '4K':
        resMultiplier = 2.0;
        break;
      case '1080p':
      default:
        resMultiplier = 1.0;
    }

    // FPS multiplier
    final fpsMultiplier = fps == '60' ? 1.5 : 1.0;

    final size = baseSize * resMultiplier * fpsMultiplier * quality;
    return '${size.toStringAsFixed(1)} MB';
  }
}

/// Export configuration screen with resolution, FPS, quality settings and export action.
class ExportScreen extends ConsumerStatefulWidget {
  final String projectId;

  const ExportScreen({super.key, required this.projectId});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolution = ref.watch(exportResolutionProvider);
    final fps = ref.watch(exportFpsProvider);
    final quality = ref.watch(exportQualityProvider);
    final isExporting = ref.watch(isExportingProvider);

    final surfaceColor =
        isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final surfaceVariant =
        isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight;

    final config = _ExportConfig(
      resolution: resolution,
      fps: fps,
      quality: quality,
    );

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Export Video'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview Thumbnail
            _buildPreviewThumbnail(isDark),

            const SizedBox(height: 24),

            // Export Settings Card
            _buildExportSettingsCard(
              isDark: isDark,
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              surfaceVariant: surfaceVariant,
              borderColor: borderColor,
              resolution: resolution,
              fps: fps,
              quality: quality,
            ),

            const SizedBox(height: 16),

            // Estimated File Size
            _buildEstimatedSizeCard(
              surfaceColor: surfaceColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              borderColor: borderColor,
              estimatedSize: config.estimatedSize,
            ),

            const SizedBox(height: 16),

            // Format Info
            _buildFormatChip(surfaceVariant, textSecondary),

            const SizedBox(height: 32),

            // Export Button
            ActionButton(
              label: 'Export Video',
              icon: Icons.download,
              variant: ActionButtonVariant.primary,
              fullWidth: true,
              isLoading: isExporting,
              onPressed: isExporting ? null : _startExport,
            ),
          ],
        ),
      ),
    );
  }

  /// Preview thumbnail with gradient and centered play icon.
  Widget _buildPreviewThumbnail(bool isDark) {
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.grey, Color(0xFF424242)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.15),
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: const Icon(Icons.play_arrow, size: 28, color: Colors.white),
        ),
      ),
    );
  }

  /// Card containing resolution, FPS, and quality settings.
  Widget _buildExportSettingsCard({
    required bool isDark,
    required Color surfaceColor,
    required Color textPrimary,
    required Color textSecondary,
    required Color surfaceVariant,
    required Color borderColor,
    required String resolution,
    required String fps,
    required double quality,
  }) {
    return Card(
      color: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: 0.5),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Export Settings',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 20),

            // Resolution
            _buildSettingRow(
              label: 'Resolution',
              labelColor: textSecondary,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: AppConstants.resolutions.map((res) {
                  final isSelected = resolution == res;
                  return Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      label: Text(res),
                      selected: isSelected,
                      onSelected: (_) {
                        ref.read(exportResolutionProvider.notifier).state = res;
                      },
                      selectedColor: AppColors.primary.withOpacity(0.15),
                      labelStyle: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primary
                            : textSecondary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.primary
                              : (isDark
                                  ? AppColors.borderDark
                                  : AppColors.borderLight),
                        ),
                      ),
                      showCheckmark: false,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Frame Rate
            _buildSettingRow(
              label: 'Frame Rate',
              labelColor: textSecondary,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: AppConstants.fpsOptions.map((f) {
                  final label = '$f FPS';
                  final isSelected = fps == f;
                  return Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: isSelected,
                      onSelected: (_) {
                        ref.read(exportFpsProvider.notifier).state = f;
                      },
                      selectedColor: AppColors.primary.withOpacity(0.15),
                      labelStyle: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primary
                            : textSecondary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.primary
                              : (isDark
                                  ? AppColors.borderDark
                                  : AppColors.borderLight),
                        ),
                      ),
                      showCheckmark: false,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Quality
            _buildSettingRow(
              label: 'Quality',
              labelColor: textSecondary,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 160,
                    child: SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: surfaceVariant,
                        thumbColor: AppColors.primary,
                        overlayColor: AppColors.primary.withOpacity(0.12),
                        trackHeight: 4,
                        thumbShape:
                            const RoundSliderThumbShape(enabledThumbRadius: 8),
                      ),
                      child: Slider(
                        value: quality,
                        min: 0.0,
                        max: 1.0,
                        divisions: 10,
                        onChanged: (value) {
                          ref.read(exportQualityProvider.notifier).state = value;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${(quality * 100).round()}%',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A row with a label on the left and control widget on the right.
  Widget _buildSettingRow({
    required String label,
    required Color labelColor,
    required Widget child,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: labelColor,
            ),
          ),
        ),
        const Spacer(),
        child,
      ],
    );
  }

  /// Card showing estimated file size.
  Widget _buildEstimatedSizeCard({
    required Color surfaceColor,
    required Color textPrimary,
    required Color textSecondary,
    required Color borderColor,
    required String estimatedSize,
  }) {
    return Card(
      color: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: 0.5),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estimated File Size',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              estimatedSize,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Based on 30-second video',
              style: TextStyle(
                fontSize: 12,
                color: textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Small info chip showing the output format.
  Widget _buildFormatChip(Color bgColor, Color textColor) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: textColor.withOpacity(0.3),
            width: 0.5,
          ),
        ),
        child: Text(
          'MP4 (H.264)',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ),
    );
  }

  /// Starts the export process with a simulated progress sheet.
  Future<void> _startExport() async {
    ref.read(isExportingProvider.notifier).state = true;

    // TODO: Implement actual video export with FFmpeg

    if (!mounted) return;

    int progress = 0;

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          // Animate progress
          if (progress < 100) {
            Future.delayed(const Duration(milliseconds: 50), () {
              if (progress < 100 && mounted) {
                setSheetState(() => progress += 2);
              }
            });
          }

          return Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.surfaceDark
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                SizedBox(
                  height: 48,
                  width: 48,
                  child: CircularProgressIndicator(
                    value: progress / 100,
                    strokeWidth: 4,
                    backgroundColor: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.surfaceVariantDark
                        : AppColors.surfaceVariantLight,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  progress < 100 ? 'Exporting... $progress%' : 'Complete!',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    // Wait for simulated export to complete, then dismiss
    await Future.delayed(const Duration(seconds: 3));

    ref.read(isExportingProvider.notifier).state = false;

    if (!mounted) return;

    Navigator.of(context).pop(); // dismiss bottom sheet

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.success),
            SizedBox(width: 12),
            Text('Video exported successfully!'),
          ],
        ),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.surfaceDark
            : AppColors.surfaceLight,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}