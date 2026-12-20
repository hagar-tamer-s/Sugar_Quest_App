import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/parent_account.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/divider_row.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/social_btn.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final double w = size.width.clamp(320.0, 480.0);
    final double hPadding = (w * 0.05).clamp(12.0, 24.0);
    final double gap = (size.height * 0.02).clamp(10.0, 20.0);
    final double logoHeight = (size.height * 0.13).clamp(80.0, 130.0);
    final double titleSize = (w * 0.07).clamp(22.0, 30.0);
    final double subtitleSize = (w * 0.038).clamp(13.0, 16.0);
    final double backIconSize = (w * 0.1).clamp(32.0, 48.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: EdgeInsets.all(hPadding),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: gap,
                      children: [
                        ArrowBack(backIconSize: backIconSize),
                        Image.asset(
                          "assets/images/logo.png",
                          height: logoHeight,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          "Join Sugar Quest",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: titleSize,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Choose how you’d like to sign up.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: subtitleSize,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBody,
                          ),
                        ),
                        const SizedBox(
                          width: double.infinity,
                          child: SocialBtn(),
                        ),
                        const SizedBox(
                          width: double.infinity,
                          child: DividerRow(),
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: CustomButton(
                            text: "Sign up with email",
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ParentAccount(currentStep: 1),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
