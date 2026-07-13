import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/widgets.dart';

/// Dummy recent file data for placeholder display.
class _RecentFile {
  final String name;
  final String size;
  final String date;

  const _RecentFile({
    required this.name,
    required this.size,
    required this.date,
  });
}

/// Placeholder recent files shown in the upload screen.
const List<_RecentFile> _dummyRecentFiles = [
  _RecentFile(name: 'video_clip_1.mp4', size: '12.4 MB', date: '2 days ago'),
  _RecentFile(name: 'video_clip_2.mp4', size: '45.8 MB', date: '5 days ago'),
  _RecentFile(name: 'video_clip_3.mp4', size: '8.2 MB', date: '1 week ago'),
  _RecentFile(name: 'video_clip_4.mp4', size: '67.1 MB', date: '2 weeks ago'),
];

/// Video upload screen.
/// Provides a drag-and-drop upload area, a record button,
/// and a list of recent files for quick access.
class UploadScreen extends ConsumerWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final surfaceColor =
        isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final surfaceVariantColor =
        isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight;
    final textPrimaryColor =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondaryColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final textTertiaryColor =
        isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Upload Media'),
        backgroundColor: surfaceColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Upload drop zone
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AppConstants.radiusLg),
                border: Border.all(
                  color: borderColor,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 80,
                    color: AppColors.primary.withOpacity(0.6),
                  ),
                  const SizedBox(height: AppConstants.spacingMd),
                  Text(
                    'Drag & drop your files here',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingXs),
                  Text(
                    'or',
                    style: TextStyle(
                      fontSize: 13,
                      color: textTertiaryColor,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingSm),
                  ActionButton(
                    label: 'Browse Files',
                    variant: ActionButtonVariant.secondary,
                    onPressed: () {
                      // TODO: Integrate file picker
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Record video button
            ActionButton(
              label: 'Record Video',
              icon: Icons.videocam,
              variant: ActionButtonVariant.secondary,
              fullWidth: true,
              onPressed: () {
                // TODO: Integrate camera
              },
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Divider with "or"
            Row(
              children: [
                Expanded(child: Divider(color: borderColor)),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacingMd),
                  child: Text(
                    'or',
                    style: TextStyle(
                      fontSize: 13,
                      color: textTertiaryColor,
                    ),
                  ),
                ),
                Expanded(child: Divider(color: borderColor)),
              ],
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Recent Files section
            Text(
              'Recent Files',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimaryColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _dummyRecentFiles.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final file = _dummyRecentFiles[index];
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusLg),
                    onTap: () {
                      // TODO: Open file for preview/editing
                    },
                    child: Container(
                      padding: const EdgeInsets.all(AppConstants.spacingMd),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusLg),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          // File icon thumbnail
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(
                                  AppConstants.radiusMd),
                            ),
                            child: const Icon(
                              Icons.video_file,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: AppConstants.spacingMd),

                          // File details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  file.name,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: textPrimaryColor,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${file.size}  •  ${file.date}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: textSecondaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // More options
                          IconButton(
                            icon: Icon(
                              Icons.more_vert,
                              color: textTertiaryColor,
                              size: 20,
                            ),
                            onPressed: () {
                              // TODO: Show file options menu
                            },
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppConstants.spacingMd),
          ],
        ),
      ),
    );
  }
}