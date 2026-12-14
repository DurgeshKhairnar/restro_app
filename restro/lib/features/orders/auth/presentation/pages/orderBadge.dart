import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;
  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color background;
    late final Color foreground;

    switch (status.toLowerCase()) {
      case 'process':
        label = 'In process';
        background = AppColors.orangeLight;
        foreground = AppColors.orange;
        break;
      case 'check-in':
        label = 'Checked in';
        background = const Color(0xFFDDF5E3);
        foreground = const Color(0xFF1B5E20);
        break;
      default:
        label = status.isEmpty ? 'Unknown' : status;
        background = const Color(0xFFEFEFEF);
        foreground = AppColors.textGrey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
      ),
    );
  }
}