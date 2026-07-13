import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../viewmodels/viewmodels.dart';
import '../../widgets/widgets.dart';

/// Templates gallery screen.
/// Displays browsable and searchable video templates filtered by category.
class TemplatesScreen extends ConsumerStatefulWidget {
  const TemplatesScreen({super.key});

  @override
  ConsumerState<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends ConsumerState<TemplatesScreen> {
  bool _isSearchVisible = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final templates = ref.watch(templatesViewModelProvider);
    final selectedCategory = ref.watch(templateCategoryProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Templates'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(_isSearchVisible ? Icons.search_off : Icons.search),
            onPressed: () {
              setState(() {
                _isSearchVisible = !_isSearchVisible;
                if (!_isSearchVisible) {
                  _searchController.clear();
                  ref.read(searchQueryProvider.notifier).state = '';
                  ref.read(templatesViewModelProvider.notifier).searchTemplates('');
                }
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar (conditionally visible)
          if (_isSearchVisible)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: AppSearchBar(
                controller: _searchController,
                hintText: 'Search templates...',
                onChanged: (query) {
                  ref.read(searchQueryProvider.notifier).state = query;
                  ref.read(templatesViewModelProvider.notifier).searchTemplates(query);
                },
              ),
            ),

          // Category filter chips
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryChip(
                  label: 'All',
                  isSelected: selectedCategory == 'All',
                  isDark: isDark,
                  onTap: () {
                    ref.read(templateCategoryProvider.notifier).state = 'All';
                    ref
                        .read(templatesViewModelProvider.notifier)
                        .filterByCategory('All');
                  },
                ),
                ...AppConstants.categories.map(
                  (category) => _buildCategoryChip(
                    label: category,
                    isSelected: selectedCategory == category,
                    isDark: isDark,
                    onTap: () {
                      ref.read(templateCategoryProvider.notifier).state = category;
                      ref
                          .read(templatesViewModelProvider.notifier)
                          .filterByCategory(category);
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Templates grid or empty state
          Expanded(
            child: templates.isEmpty
                ? _buildEmptyState(isDark)
                : _buildTemplatesGrid(templates),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip({
    required String label,
    required bool isSelected,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppConstants.animFast,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : isDark
                    ? AppColors.surfaceVariantDark
                    : AppColors.surfaceVariantLight,
            borderRadius: BorderRadius.circular(AppConstants.radiusXl),
            border: isSelected
                ? null
                : Border.all(
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected
                  ? Colors.white
                  : isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTemplatesGrid(List<Template> templates) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 2 columns on phone, 3 on tablet (600px+)
        final crossAxisCount = constraints.maxWidth >= 600 ? 3 : 2;

        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.72,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: templates.length,
          itemBuilder: (context, index) {
            final template = templates[index];
            return TemplateCard(
              template: template,
              onTap: () {
                // TODO: Use template to create project
              },
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 72,
            color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
          ),
          const SizedBox(height: 16),
          Text(
            'No templates found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try a different search or category',
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
            ),
          ),
        ],
      ),
    );
  }
}