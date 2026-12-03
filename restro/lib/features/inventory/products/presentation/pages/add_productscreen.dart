import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productButton.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productHeder.dart';
import 'package:restro/features/inventory/products/presentation/widget/categoryDropdown.dart';
import 'package:restro/features/inventory/products/presentation/widget/selection_lable.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _imageController = TextEditingController();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  // Replace with categories loaded from your API / bloc.
  final _categories = const ["Main Course","veg"];
  String? _category;

 final Product? product = Get.arguments as Product?;

  void fillToUpdate(){
    _imageController.text = product!.productImage;
    _nameController.text = product!.productName;
    _priceController.text = product!.price;
  }


  @override
  void dispose() {
    _imageController.dispose();
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    final image = _imageController.text.trim();
    final name = _nameController.text.trim();
    final price = double.tryParse(_priceController.text.trim());

    if (image.isEmpty) {
      AppSnackBar.error('Please add an image URL');
      return;
    }
    if (_category == null) {
      AppSnackBar.error('Please select a category');
      return;
    }
    if (name.isEmpty) {
      AppSnackBar.error('Please enter the product name');
      return;
    }
    if (price == null || price <= 0) {
      AppSnackBar.error('Please enter a valid price');
      return;
    }

    // TODO: send your bloc event here, for example:
   if(product != null){
        log('category = $_category');
       context.read<ProductBloc>().add(UpdateProduct(
        product!.id!,
        Product(productImage: image, productName:name, categoryName: _category!, price: price.toString())
      ));
   }else {
       context.read<ProductBloc>().add(AddProduct(
        Product(productImage: image, productName:name, categoryName: _category!, price: price.toString())
      ));
   }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AddProductTopBar(),
              const SizedBox(height: 20),
              const AddProductBanner(),
              const SizedBox(height: 16),
              _formCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _formCard() {
    if(product != null){
      fillToUpdate();
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionLabel(
              icon: Icons.assignment_outlined, text: 'Product Image'),
          const SizedBox(height: 12),
           customTextField(
            controller: _imageController,
            hintText: 'Enter Product Image Url',
            prefixIcon: Icons.image_outlined,
          ),
          const SizedBox(height: 22),
          const SectionLabel(
              icon: Icons.grid_view_rounded, text: 'Product Category'),
          const SizedBox(height: 12),
          CategoryDropdown(
            value: _category,
            items: _categories,
            onChanged: (v) => setState(() => _category = v),
          ),
          const SizedBox(height: 22),
          
          const SectionLabel(icon: Icons.title_rounded, text: 'Product Name'),
          const SizedBox(height: 12),
          customTextField(
            controller: _nameController,
            hintText: 'Enter product name',
            prefixIcon: Icons.fastfood_outlined,
          ),
          const SizedBox(height: 22),

          const SectionLabel(
              icon: Icons.currency_rupee_rounded, text: 'Product Price'),
          const SizedBox(height: 12),
          customTextField(
            controller: _priceController,
            hintText: 'Enter product price',
            prefixIcon: Icons.currency_rupee_rounded,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 26),
          BlocConsumer<ProductBloc,ProductState>(
            builder: (context,state){
              final loaded = state is ProductLoading;
              return AddProductButton(
                text:product != null ? 'Update Product':'Add Product',
                onPressed: _submit,isLoading:loaded);
            },
            listener: (BuildContext context, ProductState state) {
              if (state is ProductAdded) {
                AppSnackBar.success('Product Added Successfully');
              } else if (state is ProductFailure) {
                AppSnackBar.error(state.message);
              }
            },
          ),
          
        ],
      ),
    );
  }
}