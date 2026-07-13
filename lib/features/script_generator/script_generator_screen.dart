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
class _ShimmerLine extends AnimatedWidget {
  final double widthFactor;
  final bool isDark;

  const _ShimmerLine({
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

/// AI script generation screen.
/// Allows users to describe a video idea, configure tone/length/audience,
/// and generate an AI-powered script.
class ScriptGeneratorScreen extends ConsumerStatefulWidget {
  const ScriptGeneratorScreen({super.key});

  @override
  ConsumerState<ScriptGeneratorScreen> createState() =>
      _ScriptGeneratorScreenState();
}

class _ScriptGeneratorScreenState
    extends ConsumerState<ScriptGeneratorScreen>
    with SingleTickerProviderStateMixin {
  final _promptController = TextEditingController();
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
    _promptController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  void _onGenerate() {
    // TODO: Call AI API to generate script
    ref.read(isGeneratingScriptProvider.notifier).state = true;
    ref.read(scriptOutputProvider.notifier).state = '';

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        ref.read(scriptOutputProvider.notifier).state = dummyScriptContent;
        ref.read(isGeneratingScriptProvider.notifier).state = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedLength = ref.watch(scriptLengthProvider);
    final selectedTone = ref.watch(scriptToneProvider);
    final selectedAudience = ref.watch(scriptAudienceProvider);
    final scriptOutput = ref.watch(scriptOutputProvider);
    final isGenerating = ref.watch(isGeneratingScriptProvider);
    final hasOutput = scriptOutput.isNotEmpty;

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
        title: const Text('Script Generator'),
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
              'Describe your video idea and let AI write the perfect script',
              style: TextStyle(
                fontSize: 14,
                color: textSecondaryColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Prompt input section
            Text(
              'Your Prompt',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: textPrimaryColor,
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            TextFormField(
              controller: _promptController,
              minLines: 4,
              maxLines: 6,
              decoration: InputDecoration(
                hintText:
                    'e.g., Create a 30-second video about productivity tips for students...',
                hintStyle: TextStyle(color: textTertiaryColor, fontSize: 14),
                filled: true,
                fillColor: surfaceVariantColor,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusLg),
                  borderSide: BorderSide(color: borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusLg),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusLg),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
              style: TextStyle(color: textPrimaryColor, fontSize: 14),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Configuration card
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
                      'Configuration',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingMd),

                    // Script Length chips
                    Text(
                      'Script Length',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: textSecondaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    Row(
                      children: AppConstants.scriptLengths.map((length) {
                        final isSelected = selectedLength == length;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(
                              length,
                              style: TextStyle(
                                fontSize: 13,
                                color: isSelected
                                    ? Colors.white
                                    : textPrimaryColor,
                              ),
                            ),
                            selected: isSelected,
                            onSelected: (_) {
                              ref
                                  .read(scriptLengthProvider.notifier)
                                  .state = length;
                            },
                            selectedColor: AppColors.primary,
                            backgroundColor: surfaceVariantColor,
                            side: BorderSide(color: borderColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  AppConstants.radiusFull),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 2),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppConstants.spacingMd),

                    // Tone chips
                    Text(
                      'Tone',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: textSecondaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: AppConstants.tones.map((tone) {
                        final isSelected = selectedTone == tone;
                        return ChoiceChip(
                          label: Text(
                            tone,
                            style: TextStyle(
                              fontSize: 13,
                              color: isSelected
                                  ? Colors.white
                                  : textPrimaryColor,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (_) {
                            ref
                                .read(scriptToneProvider.notifier)
                                .state = tone;
                          },
                          selectedColor: AppColors.primary,
                          backgroundColor: surfaceVariantColor,
                          side: BorderSide(color: borderColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                AppConstants.radiusFull),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 2),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppConstants.spacingMd),

                    // Audience chips
                    Text(
                      'Audience',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: textSecondaryColor,
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingSm),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: AppConstants.audiences.map((audience) {
                        final isSelected = selectedAudience == audience;
                        return ChoiceChip(
                          label: Text(
                            audience,
                            style: TextStyle(
                              fontSize: 13,
                              color: isSelected
                                  ? Colors.white
                                  : textPrimaryColor,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (_) {
                            ref
                                .read(scriptAudienceProvider.notifier)
                                .state = audience;
                          },
                          selectedColor: AppColors.primary,
                          backgroundColor: surfaceVariantColor,
                          side: BorderSide(color: borderColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                AppConstants.radiusFull),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 2),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),

            // Generate button
            ActionButton(
              label: 'Generate Script',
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
                        'Generated Script',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textPrimaryColor,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),
                      _ShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.9,
                        isDark: isDark,
                      ),
                      _ShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.75,
                        isDark: isDark,
                      ),
                      _ShimmerLine(
                        listenable: _shimmerAnimation,
                        widthFactor: 0.85,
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Generated Script',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textPrimaryColor,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.copy,
                              size: 20,
                              color: textSecondaryColor,
                            ),
                            onPressed: () {
                              // TODO: Integrate clipboard API
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Script copied to clipboard'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.spacingMd),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: surfaceVariantColor,
                          borderRadius: BorderRadius.circular(
                              AppConstants.radiusMd),
                        ),
                        child: SelectableText(
                          scriptOutput,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: textPrimaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMd),
                      ActionButton(
                        label: 'Use in Project',
                        variant: ActionButtonVariant.primary,
                        fullWidth: true,
                        onPressed: () {
                          // TODO: Navigate to editor with generated script
                        },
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