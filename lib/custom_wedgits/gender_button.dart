import 'dart:math';

import 'package:flutter/material.dart';

import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class GenderButton extends StatefulWidget {
  final String text;
  final String icon;

  const GenderButton({super.key, required this.text, required this.icon});

  @override
  State<GenderButton> createState() => _GenderButtonState();
}

class _GenderButtonState extends State<GenderButton> {
  bool isSelected = false;

  // late final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 136,
      height: 159,
      child: FloatingActionButton(
        onPressed: () {
          print(widget.text);
          setState(() {
            isSelected = !isSelected;
          });
        },
        backgroundColor: isSelected ? AppColors.green : AppColors.lightNavy,
        foregroundColor: AppColors.lightNavy,
        hoverColor: AppColors.lightNavy,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(widget.icon, width: 39, height: 55),
            Text(
              widget.text,
              style: AppStyles.white35W700.copyWith(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
