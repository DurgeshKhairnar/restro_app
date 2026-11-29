
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackBar {

  AppSnackBar._();

  static void success(String message, {String title = 'Success'}) {
    _show(
      title: title,
      message: message,
      backgroundColor: Colors.deepOrange.shade400,
      icon: Icons.check_circle_outline,
    );
  }

  static void error(String message, {String title = 'Error'}) {
    _show(
      title: title,
      message: message,
      backgroundColor: Colors.red.shade700,
      icon: Icons.error_outline,
    );
  }

  static void warning(String message, {String title = 'Warning'}) {
    _show(
      title: title,
      message: message,
      backgroundColor: Colors.orange.shade800,
      icon: Icons.warning_amber_rounded,
    );
  }

  static void info(String message, {String title = 'Info'}) {
    _show(
      title: title,
      message: message,
      backgroundColor: Colors.blueGrey.shade800,
      icon: Icons.info_outline,
    );
  }

  // Optional: Snackbar with an Undo button (great for Todo deletions)
  static void withUndo({
    required String message,
    required VoidCallback onUndo,
    String title = 'Deleted',
  }) {
    _show(
      title: title,
      message: message,
      backgroundColor: Colors.grey.shade900,
      icon: Icons.delete_outline,
      duration: const Duration(seconds: 4),
      mainButton: TextButton(
        onPressed: () {
          if (Get.isSnackbarOpen) Get.back();
          onUndo();
        },
        child: const Text(
          'UNDO',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  static void _show({
    required String title,
    required String message,
    required Color backgroundColor,
    required IconData icon,
    Duration duration = const Duration(seconds: 3),
    TextButton? mainButton,
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor,
      colorText: Colors.white,
      icon: Icon(icon, color: Colors.white, size: 26),
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
      duration: duration,
      isDismissible: true,
      mainButton: mainButton,
    );
  }
}