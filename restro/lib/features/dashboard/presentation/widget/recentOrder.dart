import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Small colored pill showing the order status.
Widget statusBadge(String status) {
  final isCompleted = status == 'Completed';
  final background =
      isCompleted ? const Color(0xFFBDF0C8) : const Color(0xFFFFE0B2);
  final textColor =
      isCompleted ? const Color(0xFF1B5E20) : const Color(0xFFE65100);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    ),
  );
}

/// One row in the "Recent Orders" list.
Widget recentOrderTile({
  required String orderId,
  required String status,
  required String amount,
  required String time,
  String imagePath = 'assets/pizza.png',
  VoidCallback? onTap,
}) {
  return Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.orange.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Food image (falls back to an icon if the asset is missing)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                height: 62,
                width: 88,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 62,
                  width: 88,
                  color: AppColors.orangeLight,
                  child: const Icon(
                    Icons.local_pizza_rounded,
                    size: 34,
                    color: AppColors.orange,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Order id + status
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(
                    orderId,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  statusBadge(status),
                ],
              ),
            ),

            // Amount + time
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amount,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),

            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textGrey,
            ),
          ],
        ),
      ),
    ),
  );
}