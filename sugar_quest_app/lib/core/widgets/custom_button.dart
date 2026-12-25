import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    required this.text,
    this.isEnabled = true,
  });
  final void Function()? onPressed;
  final String text;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final bool active = isEnabled && onPressed != null;
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: active ? onPressed : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          backgroundColor: active ? AppColors.purple : AppColors.lavender,
          disabledBackgroundColor: AppColors.lavender,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? AppColors.white : AppColors.textBody,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}
