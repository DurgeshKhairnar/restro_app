import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/widgets/label.dart';

class SectionLabel extends StatelessWidget {
  final IconData icon;
  final String text;

  const SectionLabel({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.orange),
        const SizedBox(width: 10),
        customTextLable(text: text),
      ],
    );
  }
}