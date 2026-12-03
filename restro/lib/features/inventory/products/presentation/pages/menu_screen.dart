

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_cards.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_header.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const String _all = 'All';
  String _selectedCategory = _all;

  // Sample data - replace with your bloc / API data.
  final List<String> _categories = const [
    'Starters',
    'Pizza',
    'Burgers',
    'Drinks',
    'Desserts',
  ];

  final List<Map<String, dynamic>> _products = const [
    {
      'name': 'Margherita Pizza',
      'category': 'Pizza',
      'price': '₹450',
      'available': true,
    },
    {
      'name': 'Veg Burger',
      'category': 'Burgers',
      'price': '₹220',
      'available': true,
    },
    {
      'name': 'Paneer Tikka',
      'category': 'Starters',
      'price': '₹320',
      'available': false,
    },
    {
      'name': 'Cold Coffee',
      'category': 'Drinks',
      'price': '₹150',
      'available': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() => setState(() {}));
    context.read<ProductBloc>().add(
      LoadedProduct(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'Pizza':
        return Icons.local_pizza_rounded;
      case 'Burgers':
        return Icons.lunch_dining_rounded;
      case 'Drinks':
        return Icons.local_cafe_rounded;
      case 'Desserts':
        return Icons.icecream_rounded;
      default:
        return Icons.restaurant_rounded;
    }
  }

  int _countFor(String category) =>
      _products.where((p) => p['category'] == category).length;

  List<Map<String, dynamic>> get _filteredProducts => _selectedCategory == _all
      ? _products
      : _products.where((p) => p['category'] == _selectedCategory).toList();

  void _onAddPressed() {
    if (_tabController.index == 0) {
        Get.toNamed(Routes.addProductScreen);
        // if (mounted) {
        //     //  context.read<ProductBloc>().add(LoadedProduct());
        //  }
    } else {
      // TODO: Open the Add Category bottom sheet.
    }
  }

  void deleteProduct(String id){
    context.read<ProductBloc>().add(
      DeleteProduct(id),
    );
  }

  void editProduct(Product product){
    Get.toNamed(Routes.addProductScreen,
    arguments: product
    );
  }

  @override
  Widget build(BuildContext context) {
    final isProductsTab = _tabController.index == 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: menuFab(
        label: isProductsTab ? 'Add Product' : 'Add Category',
        onPressed: _onAddPressed,
      ),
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
          child: BlocConsumer<ProductBloc, ProductState>(
            listener: (context, state) {
                if(state is ProductFailure){
                    AppSnackBar.error(state.message);
                }
                if(state is ProductDelete){
                    AppSnackBar.success('Product Deleted');
                }
                 if(state is ProductUpdate){
                    AppSnackBar.success('Product Updated');
                }
            },
            builder: (context, state) {
              final product = state is ProductSuccess ? state.products : [];
              return Column(
                children: [
                  menuHeader(
                    title: 'Menu',
                    onBack: () => Navigator.maybePop(context),
                    onSearch: () {
                      // TODO: Open search.
                    },
                  ),

                  const SizedBox(height: 8),

                  menuTabBar(
                    controller: _tabController,
                    productCount: product.length,
                    categoryCount: _categories.length,
                  ),

                  const SizedBox(height: 4),

                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [_productsTab(state), _categoriesTab()],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _productsTab(ProductState state) {
    // final products = [];
    if(state is  ProductLoading || state is  ProductInitial){
      return Center(child : CircularProgressIndicator(color: AppColors.orange));
    }

  
    if(state is ProductSuccess){
      final products = state.products;

      return Column(
      children: [
        const SizedBox(height: 12),
        categoryChips(
          labels: [_all, ..._categories],
          selected: _selectedCategory,
          onSelected: (value) => setState(() => _selectedCategory = value),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: products.isEmpty
              ? const Center(
                  child: Text(
                    'No products in this category yet.',
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    
                    return productCard(
                      image:product.productImage,
                      name: product.productName,
                      category: product.categoryName,
                      price: product.price,
                      isAvailable: true,
                      onEdit:() => editProduct(product),
                      onDelete:() => deleteProduct(product.id!),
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
      ),);
  }

  Widget _categoriesTab() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: _categories.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final category = _categories[index];
        return categoryCard(
          name: category,
          productCount: _countFor(category),
          icon: _iconFor(category),
          onEdit: () {},
        );
      },
    );
  }
}
