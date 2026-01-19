import 'package:flutter/material.dart';
import '../constants/colors.dart';

class LogoWidget extends StatelessWidget {
  final double fontSize;

  const LogoWidget({
    super.key,
    this.fontSize = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          'Cool',
          style: TextStyle(
            color: AppColors.black,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'tchop',
          style: TextStyle(
            color: AppColors.primaryRed,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
