import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/features/tables/data/model/table_model.dart';

Color tableStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'free':
      return const Color(0xFF2E7D32);
    case 'occupied':
      return const Color(0xFFC62828);
    default:
      return AppColors.orange;          // reserved
  }
}

Color tableStatusBackground(String status) {
  switch (status.toLowerCase()) {
    case 'free':
      return const Color(0xFFDDF5E3);
    case 'occupied':
      return const Color(0xFFFDE3E1);
    default:
      return AppColors.orangeLight;     // reserved
  }
}

class TableCard extends StatelessWidget {
  final TableModel table;
  final VoidCallback onTap;

  const TableCard({super.key, required this.table, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = tableStatusColor(table.status);
    final background = tableStatusBackground(table.status);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: background, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.orange.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.table_restaurant_rounded,
                      size: 22, color: color),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    tableStatusLabel(table.status),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              table.tableNo,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.event_seat_outlined,
                    size: 16, color: AppColors.textGrey),
                const SizedBox(width: 6),
                Text(
                  '${table.seats} ${table.seats == 1 ? 'seat' : 'seats'}',
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textGrey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}