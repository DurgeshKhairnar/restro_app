

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_bloc.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_event.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_state.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_cards.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_header.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const String _all = 'All';
  String _selectedCategory = _all;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() => setState(() {}));
    context.read<ProductBloc>().add(
      LoadedProduct(),
    );
     context.read<CategoryBloc>().add(
      FetchCategory(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }



  int _countFor(String category,List<Product> products) =>
      products.where((p) => p.categoryName == category).length;



  void _onAddPressed() {
    if (_tabController.index == 0) {
        Get.toNamed(Routes.addProductScreen);
        // if (mounted) {
        //     //  context.read<ProductBloc>().add(LoadedProduct());
        //  }
    } else {
        Get.toNamed(Routes.addCategoryScreen);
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

    void deleteCategory(String id){
    context.read<CategoryBloc>().add(
      DeleteCategory(id),
    );
  }

    void editCategory(CategoryModel category){
    Get.toNamed(Routes.addCategoryScreen,
    arguments: category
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
              if (state is ProductFailure) AppSnackBar.error(state.message);
              if (state is ProductDelete) AppSnackBar.success('Product Deleted');
              if (state is ProductUpdate) AppSnackBar.success('Product Updated');
            },
            builder: (context, productState) {
              final products = productState is ProductSuccess
                  ? productState.products
                  : <Product>[];

              return BlocConsumer<CategoryBloc, CategoryState>(
                listener: (context, state) {
                  if (state is  CategoryFailuer) AppSnackBar.error(state.message);
                  if (state is CategorySuccess) {
                    AppSnackBar.success('Add Category Successfully');
                  }
                },
                builder: (context, categoryState) {
                  final categories = categoryState is CategoryFetch
                      ? categoryState.data
                      : <CategoryModel>[];

                  return Column(
                    children: [
                      menuHeader(
                        isCart:false,
                        title: 'Inventory',
                        onBack: () => Navigator.maybePop(context),
                        onSearch: () {},
                      ),
                      const SizedBox(height: 8),
                      menuTabBar(
                        controller: _tabController,
                        productCount: products.length,
                        categoryCount: categories.length,
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            _productsTab(productState,categories),
                            _categoriesTab(categoryState,products),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        )
      ),
    );
  }

  Widget _productsTab(ProductState state,List<CategoryModel>categories) {
    // final products = [];
    if(state is  ProductLoading || state is  ProductInitial){
      return Center(child : CircularProgressIndicator(color: AppColors.orange));
    }

  
    if(state is ProductSuccess){
      final products = state.products;
     final categoryName = categories.map((items) => items.categoryName);
      List<Product>  filteredProducts = _selectedCategory == _all
      ? products
      : products.where((p) => p.categoryName == _selectedCategory).toList();
      return Column(
      children: [
        const SizedBox(height: 12),
        categoryChips(
          labels: [_all, ...categoryName],
          selected: _selectedCategory,
          onSelected: (value) => setState(() => _selectedCategory = value),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: filteredProducts.isEmpty
              ? const Center(
                  child: Text(
                    'No products in this category yet.',
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  itemCount:filteredProducts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                   final product = products[index];
                     
                    return productCard(
                      image:filteredProducts[index].productImage,
                      name:filteredProducts[index].productName,
                      category: filteredProducts[index].categoryName,
                      price: filteredProducts[index].price,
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

  Widget _categoriesTab(CategoryState state,List<Product> product) {
    if(state is CategoryInitial || state is CategoryLoading){
        return Center(child:CircularProgressIndicator(backgroundColor: AppColors.orange),);
    }

    if(state is CategoryFetch){
      final categories = state.data;
       return categories.isEmpty ? Center(
                  child: Text(
                    'No products in this category yet.',
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                ) : ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: categories.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final category = categories[index];
        return categoryCard(
          name: category.categoryName,
          productCount: _countFor(category.categoryName,product),
          categoryImage:category.categoryImage,
          onEdit: () => editCategory(category),
          onDelete:() => deleteCategory(category.id!),
        );
      },
    );
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Could not load category.',
            style: TextStyle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => context.read<CategoryBloc>().add(FetchCategory()),
            style: TextButton.styleFrom(foregroundColor: AppColors.orange),
            child: const Text('Try again'),
          ),
        ],
      ),);
  }
}
