import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../viewmodels/viewmodels.dart';
import '../../widgets/widgets.dart';

/// Screen displaying all user projects in a filterable, searchable grid.
class ProjectsScreen extends ConsumerStatefulWidget {
  const ProjectsScreen({super.key});

  @override
  ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {
  static const _filterOptions = [
    'All',
    'Draft',
    'In Progress',
    'Completed',
    'Exported',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final projects = ref.watch(projectsViewModelProvider);
    final filter = ref.watch(projectFilterProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final projectsViewModel = ref.read(projectsViewModelProvider.notifier);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('My Projects'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            tooltip: 'Filter',
            onPressed: () {
              // TODO: Open advanced filter bottom sheet
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingMd,
              vertical: AppConstants.spacingSm,
            ),
            child: AppSearchBar(
              hintText: 'Search projects...',
              onChanged: (query) {
                ref.read(searchQueryProvider.notifier).state = query;
                projectsViewModel.searchProjects(query);
              },
            ),
          ),

          // Filter chips
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingMd,
              ),
              itemCount: _filterOptions.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: AppConstants.spacingSm),
              itemBuilder: (context, index) {
                final label = _filterOptions[index];
                final isSelected = filter == label;

                return ChoiceChip(
                  label: Text(label),
                  selected: isSelected,
                  onSelected: (selected) {
                    ref.read(projectFilterProvider.notifier).state = label;
                    projectsViewModel.filterByStatus(label);
                  },
                  selectedColor: AppColors.primary.withAlpha(100),
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isSelected
                        ? AppColors.primary
                        : (isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight),
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.primary
                        : (isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusFull),
                  ),
                  showCheckmark: false,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: AppConstants.spacingMd),

          // Projects grid or empty state
          Expanded(
            child: projects.isEmpty
                ? _buildEmptyState(
                    context,
                    isDark: isDark,
                    hasSearch: searchQuery.isNotEmpty || filter != 'All',
                  )
                : _buildProjectsGrid(context, projects, isDark),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-project'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Project'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        ),
      ),
    );
  }

  Widget _buildProjectsGrid(
    BuildContext context,
    List<Project> projects,
    bool isDark,
  ) {
    final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 3 : 2;

    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingMd,
        vertical: 100,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 0.72,
        crossAxisSpacing: AppConstants.spacingMd,
        mainAxisSpacing: AppConstants.spacingMd,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        return ProjectCard(
          project: project,
          onTap: () => context.push('/projects/${project.id}'),
        );
      },
    );
  }

  Widget _buildEmptyState(
    BuildContext context, {
    required bool isDark,
    required bool hasSearch,
  }) {
    final textColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.folder_off_outlined,
              size: 80,
              color: textColor,
            ),
            const SizedBox(height: AppConstants.spacingMd),
            Text(
              hasSearch ? 'No projects found' : 'Create your first project',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: AppConstants.spacingSm),
            Text(
              hasSearch
                  ? 'Try adjusting your search or filter'
                  : 'Start creating amazing AI-powered videos',
              style: TextStyle(fontSize: 14, color: textColor),
              textAlign: TextAlign.center,
            ),
            if (!hasSearch) ...[
              const SizedBox(height: AppConstants.spacingLg),
              ActionButton(
                label: 'Create Project',
                icon: Icons.add,
                variant: ActionButtonVariant.primary,
                onPressed: () => context.push('/create-project'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
