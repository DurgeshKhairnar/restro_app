import 'dart:math' show Random;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';             // formatRupee
import 'package:restro/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:restro/features/cart/presentation/bloc/cart_event.dart';
import 'package:restro/features/cart/presentation/bloc/cart_state.dart';
import 'package:restro/features/cart/presentation/widgets/cart_tile.dart';
import 'package:restro/features/menu/presentation/widgets/order_product_card.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_bloc.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_event.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text('All items will be removed from your cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<CartBloc>().add(const ClearCart());
    }
  }

  void _cancelEdit(BuildContext context) {
    context.read<CartBloc>().add(const ClearCart());
    Get.back();                                       // back to the orders list
  }

  void _placeOrder(BuildContext context, CartAdd cart) {
    final order = OrderModel(
      
      orderId: cart.editingOrderId ?? generateOrderId(),
      totalAmount: cart.totalPrice,
      itemList: cart.carts.map((c) {
        return OrderItemModel(
          productId: c.product.id ?? '',
          productName: c.product.productName,
          productImage: c.product.productImage,
          categoryName: c.product.categoryName,
          price: c.price,
          quantity: c.quantity,
        );
      }).toList(),
      status: 'process',
    );

    if (cart.isEditing) {
      context.read<OrderBloc>().add(
            UpdateOrderEvent(order, cart.editingOrderId!),
          );
    } else {
      context.read<OrderBloc>().add(AddOrderEvent(order));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.textDark,
        // title follows the mode
        title: BlocBuilder<CartBloc, CartAdd>(
          buildWhen: (old, current) => old.isEditing != current.isEditing,
          builder: (context, cart) => Text(
            cart.isEditing ? 'Edit Order' : 'My Cart',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          BlocBuilder<CartBloc, CartAdd>(
            buildWhen: (old, current) =>
                old.isEmpty != current.isEmpty ||
                old.isEditing != current.isEditing,
            builder: (context, cart) {
              if (cart.isEditing) {
                return TextButton(
                  onPressed: () => _cancelEdit(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: AppColors.orange),
                  ),
                );
              }
              return cart.carts.isEmpty
                  ? const SizedBox.shrink()
                  : TextButton(
                      onPressed: () => _confirmClear(context),
                      child: const Text(
                        'Clear',
                        style: TextStyle(color: AppColors.orange),
                      ),
                    );
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartAdd>(
        builder: (context, cart) {
          if (cart.carts.isEmpty) return const _EmptyCart();

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: cart.carts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = cart.carts[index];
              return CartItemTile(
                item: item,
                onIncrease: () => context.read<CartBloc>().add(
                      AddCart(product: item.product, quantity: 1),
                    ),
                onDecrease: () => context.read<CartBloc>().add(
                      RemoveCart(product: item.product),
                    ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<CartBloc, CartAdd>(
        builder: (context, cart) {
          if (cart.carts.isEmpty) return const SizedBox.shrink();
          return SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.orange.withValues(alpha: 0.12),
                    blurRadius: 20,
                    offset: const Offset(0, -6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Items (${cart.totalItems})',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textGrey,
                        ),
                      ),
                      Text(
                        formatRupee(cart.totalPrice),
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                      Text(
                        formatRupee(cart.totalPrice),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  BlocConsumer<OrderBloc, OrderState>(
                    listener: (context, state) {
                      if (state is OrderSuccess) {
                        // read BEFORE clearing: after ClearCart the edit mode is gone
                        final wasEditing =
                            context.read<CartBloc>().state.isEditing;

                        AppSnackBar.success(
                          wasEditing ? 'Order updated' : 'Order is Placed',
                        );
                         context.read<CartBloc>().add(const ClearCart());

                        // after an edit, return to the orders list
                        if (wasEditing) Get.back();
                      } else if (state is OrderFailuer) {
                        AppSnackBar.error(state.message);
                      }
                    },
                    builder: (context, state) {
                      final loading = state is OrderLoading;

                      return SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          // disabled while loading: a double tap cannot send twice
                          onPressed:
                              loading ? null : () => _placeOrder(context, cart),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.orange,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                                AppColors.orange.withValues(alpha: 0.6),
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            loading
                                ? 'Loading..'
                                : cart.isEditing
                                    ? 'Update Order'
                                    : 'Place Order',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

String generateOrderId() {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final random = Random().nextInt(9000) + 1000;
  return 'ORD-$timestamp-$random';
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              color: AppColors.orangeLight,
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              size: 52,
              color: AppColors.orange,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Add some items from the menu.',
            style: TextStyle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Get.back(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Browse Menu'),
          ),
        ],
      ),
    );
  }
}