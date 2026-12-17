import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 15,
            children: [
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.arrow_back,
                    color: AppColors.purple,
                    size: 34,
                  ),
                ),
              ),
              Image.asset("assets/images/logo.png", height: 107, width: 220),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Welcome",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: " back",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.purple,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Log in to continue managing your family’s care.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBody,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
