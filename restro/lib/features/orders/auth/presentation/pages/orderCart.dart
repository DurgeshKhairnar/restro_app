import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productButton.dart';
import 'package:restro/features/menu/presentation/widgets/order_product_card.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';
import 'package:restro/features/orders/auth/presentation/pages/orderBadge.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onTap;
  final VoidCallback checkIn;
  final VoidCallback? edit;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
    required this.checkIn,
    this.edit,
  });

  static const _previewCount = 2;

  @override
  Widget build(BuildContext context) {
    final totalQuantity = order.itemList.fold<int>(
      0,
      (sum, i) => sum + i.quantity,
    );
    final shown = order.itemList.take(_previewCount).toList();
    final hidden = order.itemList.length - shown.length;
    final date = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(DateTime.parse(order.createdAt).toLocal());

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderId,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDark,
                        ),
                      ),
                      if (date.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          date,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                OrderStatusBadge(status: order.status),
                if(order.status != 'check-In')
                  IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: edit,
                ),
                
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1),
            ),
            for (final item in shown)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.quantity} × ${item.productName}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    Text(
                      formatRupee(item.total),
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
            if (hidden > 0)
              Text(
                '+$hidden more ${hidden == 1 ? 'item' : 'items'}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange,
                ),
              ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$totalQuantity',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textGrey,
                  ),
                ),
                Text(
                  formatRupee(order.totalAmount),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (order.status.toLowerCase() == 'process')
              AddProductButton(
                text:order.status.toUpperCase(),
                onPressed:checkIn
              )
          ],
        ),
      ),
    );
  }
}
