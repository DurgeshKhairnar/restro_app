import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Section title on the left and "See All →" on the right.
Widget sectionHeader({
  required String title,
  VoidCallback? onSeeAll,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: const Row(
            children: [
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_rounded,
                size: 20,
                color: AppColors.orange,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}