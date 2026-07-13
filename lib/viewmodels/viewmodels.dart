import 'package:creator_ai/models/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/project.dart';
import '../models/template.dart';

/// ViewModel for Projects screen
final projectsViewModelProvider =
    StateNotifierProvider<ProjectsViewModel, List<Project>>(
  (ref) => ProjectsViewModel(),
);

class ProjectsViewModel extends StateNotifier<List<Project>> {
  ProjectsViewModel() : super(dummyProjects);

  /// Filter projects by status
  void filterByStatus(String status) {
    if (status == 'All') {
      state = dummyProjects;
    } else {
      state = dummyProjects
          .where((p) => p.statusText.toLowerCase() == status.toLowerCase())
          .toList();
    }
  }

  /// Search projects by title
  void searchProjects(String query) {
    if (query.isEmpty) {
      state = dummyProjects;
    } else {
      state = dummyProjects
          .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}

/// ViewModel for Templates screen
final templatesViewModelProvider =
    StateNotifierProvider<TemplatesViewModel, List<Template>>(
  (ref) => TemplatesViewModel(),
);

class TemplatesViewModel extends StateNotifier<List<Template>> {
  TemplatesViewModel() : super(dummyTemplates);

  /// Filter templates by category
  void filterByCategory(String category) {
    if (category == 'All') {
      state = dummyTemplates;
    } else {
      state = dummyTemplates.where((t) => t.category == category).toList();
    }
  }

  /// Search templates by title
  void searchTemplates(String query) {
    if (query.isEmpty) {
      state = dummyTemplates;
    } else {
      state = dummyTemplates
          .where((t) =>
              t.title.toLowerCase().contains(query.toLowerCase()) ||
              t.category.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}

/// ViewModel for Profile screen
final profileViewModelProvider =
    StateNotifierProvider<ProfileViewModel, Map<String, dynamic>>(
        (ref) => ProfileViewModel());

class ProfileViewModel extends StateNotifier<Map<String, dynamic>> {
  ProfileViewModel()
      : super({
          'name': dummyUser.name,
          'email': dummyUser.email,
          'avatarUrl': dummyUser.avatarUrl,
          'totalProjects': dummyUser.totalProjects,
          'totalExports': dummyUser.totalExports,
          'totalFavorites': dummyUser.totalFavorites,
          'memberSince': dummyUser.memberSince,
        });
}
