import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../widgets/widgets.dart';

/// Screen for creating a new video project with a form and live preview.
class CreateProjectScreen extends ConsumerStatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  ConsumerState<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends ConsumerState<CreateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedCategory;
  String? _selectedDuration;
  String _selectedAspectRatio = AppConstants.aspectRatios.first;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/projects'),
          tooltip: 'Back',
        ),
        title: const Text('New Project'),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Project Name ---
              _SectionLabel(label: 'Project Name'),
              const SizedBox(height: AppConstants.spacingXs),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: _inputDecoration(
                  isDark: isDark,
                  hintText: 'Enter project name',
                  prefixIcon: Icons.videocam_outlined,
                ),
                style: TextStyle(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: AppConstants.spacingLg),

              // --- Description ---
              _SectionLabel(label: 'Description'),
              const SizedBox(height: AppConstants.spacingXs),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: _inputDecoration(
                  isDark: isDark,
                  hintText: 'Describe your video idea',
                  prefixIcon: Icons.description_outlined,
                ).copyWith(
                  alignLabelWithHint: true,
                ),
                style: TextStyle(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),

              // --- Category ---
              _SectionLabel(label: 'Category'),
              const SizedBox(height: AppConstants.spacingXs),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: AppConstants.categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedCategory = value),
                decoration: _inputDecoration(
                  isDark: isDark,
                  hintText: 'Select category',
                  prefixIcon: Icons.category_outlined,
                ),
                dropdownColor: isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                style: TextStyle(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),

              // --- Duration ---
              _SectionLabel(label: 'Duration'),
              const SizedBox(height: AppConstants.spacingXs),
              DropdownButtonFormField<String>(
                value: _selectedDuration,
                items: AppConstants.durations
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedDuration = value),
                decoration: _inputDecoration(
                  isDark: isDark,
                  hintText: 'Select duration',
                  prefixIcon: Icons.timer_outlined,
                ),
                dropdownColor: isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                style: TextStyle(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppConstants.spacingLg),

              // --- Aspect Ratio ---
              _SectionLabel(label: 'Aspect Ratio'),
              const SizedBox(height: AppConstants.spacingXs),
              DropdownButtonFormField<String>(
                value: _selectedAspectRatio,
                items: AppConstants.aspectRatios
                    .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedAspectRatio = value!),
                decoration: _inputDecoration(
                  isDark: isDark,
                  hintText: 'Select aspect ratio',
                  prefixIcon: Icons.aspect_ratio,
                ),
                dropdownColor: isDark
                    ? AppColors.surfaceDark
                    : AppColors.surfaceLight,
                style: TextStyle(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: AppConstants.spacingXl),

              // --- Preview Card ---
              _SectionLabel(label: 'Preview'),
              const SizedBox(height: AppConstants.spacingXs),
              _AspectRatioPreview(
                aspectRatio: _selectedAspectRatio,
                projectName: _nameController.text,
              ),
              const SizedBox(height: AppConstants.spacingXl),

              // --- Action Buttons ---
              Row(
                children: [
                  ActionButton(
                    label: 'Cancel',
                    variant: ActionButtonVariant.ghost,
                    onPressed: () => context.go('/projects'),
                  ),
                  const SizedBox(width: AppConstants.spacingSm),
                  Expanded(
                    child: ActionButton(
                      label: 'Continue',
                      icon: Icons.arrow_forward,
                      variant: ActionButtonVariant.primary,
                      fullWidth: true,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          // TODO: Create project via backend API and navigate to project details
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Project created (placeholder)'),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacingLg),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a consistently styled [InputDecoration] for all form fields.
  InputDecoration _inputDecoration({
    required bool isDark,
    required String hintText,
    required IconData prefixIcon,
  }) {
    final fillColor =
        isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight;

    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(
        prefixIcon,
        color: isDark
            ? AppColors.textTertiaryDark
            : AppColors.textTertiaryLight,
      ),
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingMd,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.radiusLg),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.radiusLg),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.radiusLg),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.radiusLg),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(AppConstants.radiusLg),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
    );
  }
}

/// Small section label above each form field.
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// Placeholder preview card that reflects the selected aspect ratio.
class _AspectRatioPreview extends StatelessWidget {
  final String aspectRatio;
  final String projectName;

  const _AspectRatioPreview({
    required this.aspectRatio,
    required this.projectName,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Compute frame dimensions based on ratio
    final size = _frameSize(aspectRatio);
    final width = size.$1;
    final height = size.$2;

    return Center(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          gradient: AppColors.primaryGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.videocam_outlined,
              size: 48,
              color: Colors.white.withOpacity(0.8),
            ),
            const SizedBox(height: 12),
            Text(
              projectName.isNotEmpty ? projectName : 'Untitled Project',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                aspectRatio,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Returns (width, height) for the preview frame based on aspect ratio.
  (double, double) _frameSize(String ratio) {
    const base = 160.0;
    switch (ratio) {
      case '9:16':
        return (base * 9 / 16, base); // portrait
      case '16:9':
        return (base * 16 / 9, base * 9 / 16); // landscape
      case '1:1':
        return (base, base); // square
      case '4:5':
        return (base * 4 / 5, base); // portrait-ish
      default:
        return (base * 9 / 16, base);
    }
  }
}