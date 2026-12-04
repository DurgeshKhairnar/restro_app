import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/inventory/categories/data/model/categoryModel.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_bloc.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_event.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productButton.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productHeder.dart';
import 'package:restro/features/inventory/products/presentation/widget/selection_lable.dart';

class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddCategoryScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  // Replace with categories loaded from your API / bloc.
  // final _categories = const ['Main Course', 'veg'];
  // String? _category;

  File? _imageFile; // newly picked image
  final CategoryModel? category = Get.arguments as CategoryModel?; // not null = edit mode

  bool get _isEdit => category != null;

  // @override
  // void initState() {
  //   super.initState();
  //   if (_isEdit) {
  //     _nameController.text = product!.productName;
  //     _priceController.text = product!.price;
  //     // dropdown crashes if the value is not in the list
  //     _category = _categories.contains(product!.categoryName)
  //         ? product!.categoryName
  //         : null;
  //   }
  // }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null && mounted) {
      setState(() => _imageFile = File(picked.path));
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    final name = _nameController.text.trim();

    // new local file path, or the existing URL when editing
    final image = _imageFile?.path ?? category?.categoryImage ?? '';

    if (image.isEmpty) {
      AppSnackBar.error('Please choose an image');
      return;
    }
    if (name.isEmpty) {
      AppSnackBar.error('Please enter the product name');
      return;
    }

    final newProduct = CategoryModel(
      categoryImage: image,
      categoryName: name,
    );

    if (_isEdit) {
      // context.read<CategoryBloc>().add(UpdateProduct(product!.id!, newProduct));
    } else {
      context.read<CategoryBloc>().add(AddCategory(newProduct));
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

  Widget _imagePicker() {
    final Widget child;

    if (_imageFile != null) {
      child = Image.file(_imageFile!, fit: BoxFit.cover);
    } else if (_isEdit && category!.categoryImage.isNotEmpty) {
      child = Image.network(
        category!.categoryImage,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.broken_image_outlined,
          color: AppColors.textGrey,
        ),
      );
    } else {
      child = const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_photo_alternate_outlined,
              size: 48, color: AppColors.orange),
          SizedBox(height: 8),
          Text('Tap to choose image',
              style: TextStyle(color: AppColors.textGrey)),
        ],
      );
    }

    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 170,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: SizedBox.expand(child: child),
      ),
    );
  }

  Widget _formCard() {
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
              icon: Icons.assignment_outlined, text: 'Category Image'),
          const SizedBox(height: 12),
          _imagePicker(),
          const SizedBox(height: 22),

          const SectionLabel(icon: Icons.title_rounded, text: 'Category Name'),
          const SizedBox(height: 12),
          customTextField(
            controller: _nameController,
            hintText: 'Enter category name',
            prefixIcon: Icons.fastfood_outlined,
          ),
          const SizedBox(height: 26),

          BlocConsumer<CategoryBloc, CategoryState>(
            listener: (context, state) {
              if (state is CategorySuccess) {
                AppSnackBar.success(_isEdit
                    ? 'Category Updated Successfully'
                    : 'Category Added Successfully');
                Get.back();
              } else if (state is CategoryFailuer) {
                AppSnackBar.error(state.message);
              }
            },
            builder: (context, state) {
              final loading = state is CategoryLoading;
              return AddProductButton(
                text: _isEdit ? 'Update Category' : 'Add Category',
                onPressed: loading ? null : _submit,
                isLoading: loading,
              );
            },
          ),
        ],
      ),
    );
  }
}