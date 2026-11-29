import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Products | Categories switch with an orange selected pill.
Widget menuTabBar({
  required TabController controller,
  required int productCount,
  required int categoryCount,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppColors.orange.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: TabBar(
      controller: controller,
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(12),
      ),
      labelColor: AppColors.textDark,
      unselectedLabelColor: AppColors.textGrey,
      labelStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      unselectedLabelStyle:
          const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      splashBorderRadius: BorderRadius.circular(12),
      tabs: [
        Tab(height: 44, text: 'Products · $productCount'),
        Tab(height: 44, text: 'Categories · $categoryCount'),
      ],
    ),
  );
}

/// Horizontal list of filter chips (first one is usually "All").
Widget categoryChips({
  required List<String> labels,
  required String selected,
  required ValueChanged<String> onSelected,
}) {
  return SizedBox(
    height: 44,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: labels.length,
      separatorBuilder: (_, __) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final label = labels[index];
        final isSelected = label == selected;
        return GestureDetector(
          onTap: () => onSelected(label),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.textDark : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isSelected ? AppColors.textDark : AppColors.border,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textGrey,
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// Orange floating "+ Add ..." button. The label changes per tab.
Widget menuFab({required String label, VoidCallback? onPressed}) {
  return FloatingActionButton.extended(
    onPressed: onPressed,
    backgroundColor: AppColors.orange,
    foregroundColor: AppColors.textDark,
    elevation: 4,
    icon: const Icon(Icons.add_rounded, size: 26),
    label: Text(
      label,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    ),
  );
}