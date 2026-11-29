import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Single stat card: icon, number and label.
Widget statCard({
  required IconData icon,
  required Color iconColor,
  required String value,
  required String label,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: AppColors.orange.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Column(
      children: [
        Icon(icon, size: 38, color: iconColor),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 11, color: AppColors.textGrey),
        ),
      ],
    ),
  );
}

/// Row of four stat cards.
Widget statsRow() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        Expanded(
          child: statCard(
            icon: Icons.room_service_rounded,
            iconColor: AppColors.orange,
            value: '24',
            label: 'Total Orders',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: statCard(
            icon: Icons.calendar_month_rounded,
            iconColor: const Color(0xFF5B8DEF),
            value: '8',
            label: 'Table Bookings',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: statCard(
            icon: Icons.inventory_2_rounded,
            iconColor: AppColors.orange,
            value: '12',
            label: 'Products',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: statCard(
            icon: Icons.groups_rounded,
            iconColor: AppColors.orange,
            value: '5',
            label: 'Categories',
          ),
        ),
      ],
    ),
  );
}