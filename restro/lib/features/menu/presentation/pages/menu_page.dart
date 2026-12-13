import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:restro/features/cart/presentation/bloc/cart_event.dart';
import 'package:restro/features/cart/presentation/bloc/cart_state.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_bloc.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_state.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_header.dart';
import 'package:restro/features/menu/presentation/widgets/order_product_card.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreen();
}

class _MenuScreen extends State<MenuScreen> {
  static const String _all = 'All';
  String _selectedCategory = _all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE8CC), AppColors.background],
            stops: [0, 0.28],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, productState) {
              return BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  final categories = state is CategoryFetch
                      ? state.data
                      : <CategoryModel>[];
                  return Column(
                    children: [
                      menuHeader(
                        isCart:true,
                        title: 'Menu',
                        onBack: () => Navigator.maybePop(context),
                        onSearch: () {},
                       onCart:() => Get.toNamed(Routes.cart)
                      ),
                      Expanded(child: _productTab(productState, categories)),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _productTab(ProductState state, List<CategoryModel> categorys) {
    if (state is ProductInitial || state is ProductLoading) {
      return Center(child: CircularProgressIndicator(color: AppColors.orange));
    }
    if (state is ProductSuccess) {
      final products = state.products;
      final categoryName = categorys
          .map((items) => items.categoryName)
          .toList();
      final filterProduct = _selectedCategory == _all
          ? products
          : products
                .where((items) => _selectedCategory == items.categoryName)
                .toList();
      return Column(
        children: [
          categoryChips(
            labels: [_all, ...categoryName],
            selected: _selectedCategory,
            onSelected: (value) => setState(() => _selectedCategory = value),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filterProduct.isEmpty
                ? const Center(
                    child: Text(
                      'No products in this category yet.',
                      style: TextStyle(color: AppColors.textGrey),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: filterProduct.length,
                    // separatorBuilder: (_, __) => const SizedBox(height: 12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // number of columns
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 250,
                        ),
                    itemBuilder: (context, index) {
                      final product = filterProduct[index];
                      return BlocBuilder<CartBloc, CartAdd>(
                        builder: (context, state) {
                          return OrderProductCard(
                            image: product.productImage,
                            name: product.productName,
                            category: product.categoryName,
                            price:
                                double.tryParse(product.price.toString()) ?? 0,
                            quantity: state.quantityOf(product.id),
                            onIncrease: () => context.read<CartBloc>().add(AddCart(product:product, quantity:1)),
                            onDecrease: () =>context.read<CartBloc>().add(RemoveCart(product:product)),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Could not load products.',
            style: TextStyle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => context.read<ProductBloc>().add(LoadedProduct()),
            style: TextButton.styleFrom(foregroundColor: AppColors.orange),
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}
