import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';

/// Shimmer placeholder line that animates a gradient sweep.
class _CaptionShimmerLine extends AnimatedWidget {
  final double widthFactor;
  final bool isDark;

  const _CaptionShimmerLine({
    required super.listenable,
    required this.widthFactor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 16,
      width: screenWidth * widthFactor,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.surfaceVariantDark,
                  AppColors.borderDark,
                  AppColors.surfaceVariantDark,
                ]
              : [
                  AppColors.surfaceVariantLight,
                  AppColors.borderLight,
                  AppColors.surfaceVariantLight,
                ],
          stops: const [0.0, 0.5, 1.0],
          begin: Alignment(animation.value - 0.5, 0.0),
          end: Alignment(animation.value + 0.5, 0.0),
        ),
      ),
    );
  }
}

/// AI caption generation screen.
/// Generates engaging captions and hashtags for videos based on
/// a title and description input.
class CaptionGeneratorScreen extends ConsumerStatefulWidget {
  const CaptionGeneratorScreen({super.key});

  @override
  ConsumerState<CaptionGeneratorScreen> createState() =>
      _CaptionGeneratorScreenState();
}

class _CaptionGeneratorScreenState
    extends ConsumerState<CaptionGeneratorScreen>
    with SingleTickerProviderStateMixin {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _shimmerAnimation =
        Tween<double>(begin: -1.0, end: 2.0).animate(_shimmerController);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  void _onGenerate() {
    // TODO: Call AI API to generate caption
    ref.read(isGeneratingCaptionProvider.notifier).state = true;
    ref.read(captionOutputProvider.notifier).state = '';

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        final buffer = StringBuffer();
        buffer.writeln(dummyCaption.title);
        buffer.writeln();
        buffer.writeln(dummyCaption.description);
        buffer.writeln();
        buffer.write(dummyCaption.hashtags.join(' '));
        ref.read(captionOutputProvider.notifier).state = buffer.toString();
        ref.read(isGeneratingCaptionProvider.notifier).state = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final captionOutput = ref.watch(captionOutputProvider);
    final isGenerating = ref.watch(isGeneratingCaptionProvider);
    final hasOutput = captionOutput.isNotEmpty;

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

    InputDecoration _buildInputDecoration({
      required String hintText,
      IconData? icon,
    }) {
      return InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: textTertiaryColor, fontSize: 14),
        prefixIcon: icon != null
            ? Icon(icon, color: textTertiaryColor, size: 20)
            : null,
        filled: true,
        fillColor: surfaceVariantColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.all(16),
      );
    }

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Caption Generator'),
        backgroundColor: surfaceColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subtitle
            Text(
              'Generate engaging captions and hashtags for your videos',
              style: TextStyle(
                fontSize: 14,
                color: textSecondaryColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Video Title input
            Card(
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppConstants.radiusLg),
                side: BorderSide(color: borderColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Video Title',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    TextFormField(
                      controller: _titleController,
                      decoration: _buildInputDecoration(
                        hintText: 'What is your video about?',
                        icon: Icons.title,
                      ),
                      style: TextStyle(color: textPrimaryColor, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingMd),

            // Description input
            Card(
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(AppConstants.radiusLg),
                side: BorderSide(color: borderColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      decoration: _buildInputDecoration(
                        hintText:
                            'Briefly describe your video content...',
                        icon: Icons.description,
                      ),
                      style: TextStyle(color: textPrimaryColor, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Generate button
            ActionButton(
              label: 'Generate Caption',
              icon: Icons.auto_awesome,
              variant: ActionButtonVariant.primary,
              fullWidth: true,
              isLoading: isGenerating,
              onPressed: isGenerating ? null : _onGenerate,
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Shimmer loading placeholder
            if (isGenerating)
              Card(
                color: surfaceColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusLg),
                  side: BorderSide(color: borderColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Generated Caption',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textPrimaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),
                      _CaptionShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.85,
                        isDark: isDark,
                      ),
                      _CaptionShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.7,
                        isDark: isDark,
                      ),
                      _CaptionShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.9,
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
              ),

            // Output section
            if (!isGenerating && hasOutput)
              Card(
                color: surfaceColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusLg),
                  side: BorderSide(color: borderColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Text(
                        'Generated Caption',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textPrimaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),

                      // Title
                      Text(
                        dummyCaption.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textPrimaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingSm),

                      // Description
                      Text(
                        dummyCaption.description,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: textSecondaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),

                      // Hashtags
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: dummyCaption.hashtags.map((hashtag) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(
                                  AppConstants.radiusFull),
                            ),
                            child: Text(
                              hashtag,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.accentDark,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: AppConstants.spacingLg),

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: ActionButton(
                              label: 'Copy',
                              variant: ActionButtonVariant.secondary,
                              onPressed: () {
                                // TODO: Integrate clipboard API
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Caption copied to clipboard'),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: AppConstants.spacingSm),
                          Expanded(
                            child: ActionButton(
                              label: 'Use in Project',
                              variant: ActionButtonVariant.primary,
                              onPressed: () {
                                // TODO: Navigate to editor with caption
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: AppConstants.spacingMd),
          ],
        ),
      ),
    );
  }
}