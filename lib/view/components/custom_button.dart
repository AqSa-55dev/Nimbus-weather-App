import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
class CustomButton extends StatelessWidget {
  final Color buttonColor;
  final String buttonText;
  final Color textColor;
  final void Function()? onButtonTap;
  const CustomButton({super.key, required this.buttonColor, required this.buttonText, this.onButtonTap, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onButtonTap,
      child: Container(
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.whiteColor,
            )
        ),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(
              color: textColor,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
