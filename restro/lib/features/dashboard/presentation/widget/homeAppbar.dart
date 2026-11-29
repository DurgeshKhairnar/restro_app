import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Menu icon + logo/title in the center + notification bell.
Widget homeAppBar({
  VoidCallback? onMenuTap,
  VoidCallback? onNotificationTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // IconButton(
        //   onPressed: onMenuTap,
        //   icon: const Icon(
        //     Icons.menu_rounded,
        //     size: 30,
        //     color: AppColors.textDark,
        //   ),
        // ),
        Row(
          children: [
            const Icon(
              Icons.restaurant_rounded,
              size: 38,
              color: AppColors.orange,
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Restaurant',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                    height: 1.1,
                  ),
                ),
                Text(
                  'Management',
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 1,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ],
        ),
        IconButton(
          onPressed: onNotificationTap,
          icon: const Icon(
            Icons.notifications_none_rounded,
            size: 30,
            color: AppColors.textDark,
          ),
        ),
      ],
    ),
  );
}