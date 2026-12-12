import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:restro/features/cart/presentation/bloc/cart_state.dart';

Widget _roundIconButton({
  required IconData icon,
  required String tooltip,
  VoidCallback? onPressed,
}) {
  return IconButton(
    onPressed: onPressed,
    tooltip: tooltip,
    style: IconButton.styleFrom(
      backgroundColor: Colors.white,
      fixedSize: const Size(44, 44),
    ),
    icon: Icon(icon, color: AppColors.textDark, size: 22),
  );
}

/// Back button, title, search button and (optional) cart button with a count badge.
Widget menuHeader({
  required String title,
  bool isCart = false,            // default false: old screens still compile
  VoidCallback? onBack,
  VoidCallback? onSearch,
  VoidCallback? onCart,
}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
    child: Row(
      children: [
        _roundIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          tooltip: 'Back',
          onPressed: onBack,
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
        _roundIconButton(
          icon: Icons.search_rounded,
          tooltip: 'Search menu',
          onPressed: onSearch,
        ),
        if (isCart) ...[
          const SizedBox(width: 5),
          customCart(onCart: onCart),
        ],
      ],
    ),
  );
}

Widget customCart({VoidCallback? onCart}) {
  return BlocBuilder<CartBloc, CartAdd>(
  
    // buildWhen: (old, current) => old.totalItems != current.totalItems,
    builder: (context, cart) {
      final count = cart.carts.length;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          _roundIconButton(
            icon: Icons.shopping_cart_rounded,
            tooltip: 'Cart',
            onPressed: onCart,
          ),
          if (count > 0)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  count > 99 ? '99+' : '$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}