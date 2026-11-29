import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// One quick action card: big icon with a label under it.
Widget quickActionCard({
  required IconData icon,
  required String label,
  VoidCallback? onTap,
}) {
  return Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(22),
    elevation: 0,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: AppColors.orange.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 46, color: AppColors.orange),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 2 x 2 grid of quick action cards.
Widget quickActions({
  VoidCallback? onAddProduct,
  VoidCallback? onBookTable,
  VoidCallback? onViewOrders,
  VoidCallback? onManageMenu,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 1.7,
      children: [
        quickActionCard(
          icon: Icons.inventory_2_rounded,
          label: 'Add Product',
          onTap: onAddProduct,
        ),
        quickActionCard(
          icon: Icons.calendar_month_rounded,
          label: 'Book Table',
          onTap: onBookTable,
        ),
        quickActionCard(
          icon: Icons.assignment_rounded,
          label: 'View Orders',
          onTap: onViewOrders,
        ),
        quickActionCard(
          icon: Icons.room_service_rounded,
          label: 'Manage Menu',
          onTap: onManageMenu,
        ),
      ],
    ),
  );
}