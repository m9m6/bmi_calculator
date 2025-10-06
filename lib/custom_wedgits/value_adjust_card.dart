import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import 'botton_icon_reused.dart';

class ValueAdjustCard extends StatelessWidget {
  final String title;
  final num value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ValueAdjustCard({
    Key? key,
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 136,
      height: 159,
      decoration: BoxDecoration(
        color: AppColors.lightNavy,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title.toUpperCase(),
              style: AppStyles.white35W700.copyWith(fontSize: 24),
            ),
            Text(
              value.toString(),
              style: AppStyles.white20W500.copyWith(fontSize: 25),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ButtonIconReused(
                  icon: Icons.remove,
                  onPressed: onDecrement,
                ),
                ButtonIconReused(
                  icon: Icons.add,
                  onPressed: onIncrement,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
