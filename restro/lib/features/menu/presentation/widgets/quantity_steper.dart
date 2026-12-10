import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';

/// "Add" button when quantity is 0, otherwise  [-]  2  [+]
/// fullWidth: true stretches it to the width of a grid card.
class QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final bool fullWidth;

  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    if (quantity == 0) {
      return SizedBox(
        height: 38,
        width: fullWidth ? double.infinity : null,
        child: ElevatedButton(
          onPressed: onIncrease,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Add',
              style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      );
    }

    final count = Text(
      '$quantity',
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      ),
    );

    return Container(
      height: 38,
      width: fullWidth ? double.infinity : null,
      decoration: BoxDecoration(
        color: AppColors.orangeLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        children: [
          _StepButton(icon: Icons.remove, onTap: onDecrease),
          fullWidth ? Expanded(child: count) : SizedBox(width: 32, child: count),
          _StepButton(icon: Icons.add, onTap: onIncrease),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _StepButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 40,
        height: 38,
        child: Icon(icon, size: 20, color: AppColors.orange),
      ),
    );
  }
}