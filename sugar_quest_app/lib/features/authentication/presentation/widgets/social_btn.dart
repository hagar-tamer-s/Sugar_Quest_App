import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class SocialBtn extends StatelessWidget {
  const SocialBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: AppColors.white,
      ),
      child: Row(
        spacing: 3,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/icon.png", height: 50, width: 50),
          Text(
            "Continue with Google",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              fontFamily: 'Poppins',
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
