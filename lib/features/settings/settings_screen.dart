import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';

/// Settings screen.
/// Provides appearance, notification, about, and account settings.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeMode = ref.watch(themeModeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/profile'),
        ),
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Appearance ──────────────────────────────────────────────
            _buildSectionHeader('Appearance'),
            SettingsTile(
              icon: Icons.dark_mode,
              title: 'Dark Mode',
              subtitle: 'Toggle dark theme',
              trailing: Switch.adaptive(
                value: isDarkMode,
                activeColor: AppColors.primary,
                onChanged: (_) {
                  ref.read(themeModeProvider.notifier).toggleTheme();
                },
              ),
            ),
            SettingsTile(
              icon: Icons.palette_outlined,
              title: 'App Theme',
              subtitle: 'Customize colors',
              onTap: () {
                // TODO: Implement theme customization
              },
            ),
            SettingsTile(
              icon: Icons.text_fields,
              title: 'Language',
              subtitle: 'English (US)',
              trailing: Text(
                'English (US)',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              onTap: () {
                // TODO: Implement language selection
              },
            ),

            const SizedBox(height: AppConstants.spacingLg),

            // ── Notifications ───────────────────────────────────────────
            _buildSectionHeader('Notifications'),
            SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Push Notifications',
              subtitle: 'Manage notifications',
              onTap: () {
                // TODO: Integrate notification settings
              },
            ),
            SettingsTile(
              icon: Icons.email_outlined,
              title: 'Email Updates',
              subtitle: 'Weekly digest',
              onTap: () {
                // TODO: Integrate email preferences
              },
            ),

            const SizedBox(height: AppConstants.spacingLg),

            // ── About ──────────────────────────────────────────────────
            _buildSectionHeader('About'),
            SettingsTile(
              icon: Icons.info_outline,
              iconColor: AppColors.info,
              title: 'About CreatorAI',
              subtitle: 'Version 1.0.0',
              trailing: Text(
                'v1.0.0',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              onTap: () => _showAboutDialog(context),
            ),
            SettingsTile(
              icon: Icons.privacy_tip_outlined,
              iconColor: AppColors.primary,
              title: 'Privacy Policy',
              subtitle: 'Read our privacy policy',
              onTap: () {
                // TODO: Open privacy policy URL
              },
            ),
            SettingsTile(
              icon: Icons.description_outlined,
              iconColor: AppColors.primary,
              title: 'Terms of Service',
              subtitle: 'Read our terms',
              onTap: () {
                // TODO: Open terms of service URL
              },
            ),

            const SizedBox(height: AppConstants.spacingLg),

            // ── Account ────────────────────────────────────────────────
            _buildSectionHeader('Account'),
            SettingsTile(
              icon: Icons.logout,
              iconColor: AppColors.error,
              title: 'Sign Out',
              subtitle: 'Sign out of your account',
              onTap: () {
                // TODO: Implement sign out
              },
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// Builds a section header label.
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: AppConstants.spacingSm),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: AppColors.primary,
        ),
      ),
    );
  }

  /// Shows an about dialog with app information.
  void _showAboutDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor:
            isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppConstants.radiusSm),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'CreatorAI',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'AI-Powered Video Studio',
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 16),
            _buildAboutInfoRow(
              label: 'Version',
              value: '1.0.0',
              isDark: isDark,
            ),
            _buildAboutInfoRow(
              label: 'Build',
              value: '2025.01.1',
              isDark: isDark,
            ),
            _buildAboutInfoRow(
              label: 'Framework',
              value: 'Flutter',
              isDark: isDark,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutInfoRow({
    required String label,
    required String value,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? AppColors.textTertiaryDark
                  : AppColors.textTertiaryLight,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ],
      ),
    );
  }
}