import 'package:bmi_calculator/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ButtonIconReused extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const ButtonIconReused({
    Key? key,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
          backgroundColor: Colors.white,
          foregroundColor: Colors.white,
        ),
        child: Icon(
          icon,
          size: 30,
          fontWeight: FontWeight.w800,
          color: AppColors.lightNavy,
        ),
      ),
    );
  }
}
