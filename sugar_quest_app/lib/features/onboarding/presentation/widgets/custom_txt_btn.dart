import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/login_screen.dart';

class CustomTxtBtn extends StatelessWidget {
  const CustomTxtBtn({super.key});
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      },
      child: Text(
        "Skip",
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: AppColors.deepPurple,
        ),
      ),
    );
  }
}
