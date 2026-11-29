import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// Orange banner with greeting text and chef illustration.
Widget welcomeBanner({
  required String greeting,
  required String message,
  String imagePath = 'assets/chefh.png',
}) {
  return Container(
    height: 175,
    margin: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFB02E), Color(0xFFFF9800)],
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.orange.withValues(alpha: 0.25),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        children: [
          // Decorative circle
          Positioned(
            right: -40,
            bottom: -50,
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.15),
              ),
            ),
          ),

          // Chef image (falls back to an icon if the asset is missing)
          Positioned(
            right: 10,
            bottom: 0,
            top: 12,
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Padding(
                padding: EdgeInsets.only(right: 20, top: 20),
                child: Icon(
                  Icons.soup_kitchen_rounded,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Text
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 150, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$greeting 👋',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}