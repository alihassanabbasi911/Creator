import 'package:flutter/material.dart';

/// Reusable search bar widget.
/// Supports a hint text and an optional on-changed callback.
class AppSearchBar extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  const AppSearchBar({
    super.key,
    this.hintText = 'Search...',
    this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(
          Icons.search,
          color: isDark
              ? const Color(0xFFB2BEC3)
              : const Color(0xFF636E72),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            Icons.tune,
            color: isDark
                ? const Color(0xFFB2BEC3)
                : const Color(0xFF636E72),
            size: 20,
          ),
          onPressed: () {
            // TODO: Open filter options
          },
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF2A2A3C) : const Color(0xFFF5F5F5),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}