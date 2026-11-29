import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

class customTextLable extends StatelessWidget{
  final String text;
  const customTextLable({
    required this.text,
    super.key});

  @override
  Widget build(BuildContext context){
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: AppColors.textDark,
      ),
    );
  }
}