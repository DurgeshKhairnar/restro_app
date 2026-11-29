import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

Widget _roundIconButton({
  required IconData icon,
  required String tooltip,
  VoidCallback? onPressed,
}) {
  return IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    style: IconButton.styleFrom(
      backgroundColor: Colors.white,
      fixedSize: const Size(44, 44),
    ),
    icon: Icon(icon, color: AppColors.textDark, size: 22),
  );
}

/// Back button, centered title and search button.
Widget menuHeader({
  required String title,
  VoidCallback? onBack,
  VoidCallback? onSearch,
}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _roundIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          tooltip: 'Back',
          onPressed: onBack,
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        _roundIconButton(
          icon: Icons.search_rounded,
          tooltip: 'Search menu',
          onPressed: onSearch,
        ),
      ],
    ),
  );
}