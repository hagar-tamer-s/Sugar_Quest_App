import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/parent_account.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/relation_with_child.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/otp_input.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  void _onContinue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RelationWithChild(currentStep: currentStep + 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController pinController = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArrowBack(backIconSize: 38),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 17,
                  children: [
                    StepProgressBar(
                      currentStep: currentStep,
                      totalSteps: totalSteps,
                      label: "Your account",
                    ),
                    Text(
                      "Verify your email",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Enter the 6-digit code we sent to your email address.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                      ),
                    ),
                    OtpInput(
                      pinController: pinController,
                      onResend: () async {},
                    ),

                    AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Didn’t receive it?",
                      body: "Check your spam folder, or request a new code when the timer ends.",
                    ),

                    CustomButton(
                      text: "Verify email",
                      onPressed: () => _onContinue(context),
                    ),

                    Align(
                      alignment: AlignmentGeometry.center,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ParentAccount(currentStep: 1),
                            ),
                          );
                        },
                        child: Text(
                          "Change email address",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: AppColors.deepPurple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
