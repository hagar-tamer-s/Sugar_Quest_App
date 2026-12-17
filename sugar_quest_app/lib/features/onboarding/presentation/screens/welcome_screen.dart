import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/screens/onboarding_page_view.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isArabic = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 40,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 15,
                      children: [
                        SizedBox(
                          height: constraints.maxHeight * 0.4,

                          child: Image.asset(
                            "assets/images/Companion illustration.png",
                            fit: BoxFit.contain,
                          ),
                        ),
                        Text(
                          "Welcome to Sugar Quest!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Diabetes care made fun: daily quests, coins, and a friendly buddy cheering your child on. Parents and doctors stay connected every step of the way.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBody,
                          ),
                        ),
                        CustomButton(
                          text: "Get Started",
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OnboardingPageView(),
                              ),
                            );
                          },
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Already have an account? Log in",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              color: AppColors.deepPurple,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              child: Text(
                                "العربية",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: isArabic
                                      ? AppColors.deepPurple
                                      : AppColors.textBody,
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  isArabic = true;
                                });
                              },
                            ),

                            SizedBox(
                              height: 20,
                              child: VerticalDivider(
                                thickness: 1.5,
                                width: 20,
                                color: AppColors.textBody,
                              ),
                            ),

                            TextButton(
                              child: Text(
                                "English",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: isArabic
                                      ? AppColors.textBody
                                      : AppColors.deepPurple,
                                ),
                              ),

                              onPressed: () {
                                setState(() {
                                  isArabic = false;
                                });
                              },
                            ),
                          ],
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
