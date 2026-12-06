import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: AppColors.orange.withValues(alpha: 0.08),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  );
}

Widget _iconBox(IconData icon, double size) {
  return Container(
    height: size,
    width: size,
    decoration: BoxDecoration(
      color: AppColors.orangeLight,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Icon(icon, size: size * 0.47, color: AppColors.orange),
  );
}

Widget _editButton({required String tooltip, VoidCallback? onPressed}) {
  return IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    style: IconButton.styleFrom(
      backgroundColor: const Color(0xFFFFF3E6),
      fixedSize: const Size(44, 44),
    ),
    icon: const Icon(Icons.edit_outlined, size: 20, color: AppColors.orange),
  );
}

Widget _deleteButton({required String tooltip, VoidCallback? onPressed}) {
  return IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    style: IconButton.styleFrom(
      backgroundColor: Colors.red.shade50,
      fixedSize: const Size(44, 44),
    ),
    icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
  );
}

/// Green "Available" / red "Sold out" pill.
Widget availabilityBadge(bool isAvailable) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: isAvailable ? const Color(0xFFDDF5E3) : const Color(0xFFFDE3E1),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      isAvailable ? 'Available' : 'Sold out',
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isAvailable ? const Color(0xFF1B5E20) : const Color(0xFF8C1D18),
      ),
    ),
  );
}

/// One product row in the Products tab.
Widget productCard({
  required String image,
  required String name,
  required String category,
  required String price,
  required bool isAvailable,
  VoidCallback? onEdit,
  VoidCallback? onDelete,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              image,
              width: 60,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      price.toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    availabilityBadge(isAvailable),
                  ],
                ),
              ],
            ),
          ),
          _editButton(tooltip: 'Edit $name', onPressed: onEdit),
          _deleteButton(tooltip: 'Delete $name', onPressed: onDelete)
        ],
      ),
    ),
  );
}

/// One category row in the Categories tab.
Widget categoryCard({
  required String name,
  required int productCount,
  required String categoryImage,
  VoidCallback? onEdit,
   VoidCallback? onDelete,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              categoryImage,
              width: 60,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  productCount == 1 ? '1 product' : '$productCount products',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          _editButton(tooltip: 'Edit $name', onPressed: onEdit),
          _deleteButton(tooltip: 'Delete $name', onPressed: onDelete)
        ],
      ),
    ),
  );
}