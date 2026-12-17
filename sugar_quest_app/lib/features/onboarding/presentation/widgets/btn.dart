import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class Btn extends StatelessWidget {
  const Btn({
    super.key,
    this.onPressed,
    required this.text,
    required this.icon,
  });
  final void Function()? onPressed;
  final String text;
  final Icon icon;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(12),
        backgroundColor: AppColors.purple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
            ),
          ),
          icon,
        ],
      ),
    );
  }
}
