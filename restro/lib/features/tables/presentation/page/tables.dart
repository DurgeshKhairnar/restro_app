import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_header.dart';

class TableScreen extends StatefulWidget {
  const TableScreen({super.key});

  @override
  State<TableScreen> createState() => _TableScreen();
}

class _TableScreen extends State<TableScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: menuFab(label: 'Add Table', onPressed: () {}),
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
          child: Column(
            children: [
              menuHeader(
                isCart: false,
                title: 'Tables',
                onBack: () => Navigator.maybePop(context),
                onSearch: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
