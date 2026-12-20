import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/verify_email_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class ParentAccount extends StatelessWidget {
  ParentAccount({super.key, this.currentStep = 1});
  final int currentStep;
  static const int totalSteps = 5;

  void _onContinue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VerifyEmailScreen(currentStep: currentStep + 1),
      ),
    );
  }

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ArrowBack(backIconSize: 38),
              Padding(
                padding: EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 17,
                  children: [
                    StepProgressBar(
                      currentStep: 1,
                      totalSteps: totalSteps,
                      label: "Your account",
                    ),
                    Text(
                      "Create your parent account",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Start with the adult who will manage your child’s profile.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                      ),
                    ),

                    AuthTextField(
                      controller: fullNameController,
                      hint: "Enter your full name",
                      label: "Parent full name *",
                    ),
                    AuthTextField(
                      controller: phoneController,
                      hint: "+20 1X XXX XXXX",
                      label: "Phone number *",
                    ),
                    AuthTextField(
                      controller: emailController,
                      hint: "Enter your email address",
                      label: "Email address *",
                    ),
                    AuthTextField(
                      controller: passController,
                      hint: "Create a strong password",
                      label: "Password *",
                      preIcon: Icon(Icons.lock_outline),
                      sufIcon: Icon(Icons.visibility_outlined),
                    ),
                    AuthTextField(
                      controller: confirmPassController,
                      hint: "Re-enter your password",
                      label: "Confirm password *",
                      preIcon: Icon(Icons.lock_outline),
                      sufIcon: Icon(Icons.visibility_outlined),
                    ),

                    AuthContainer(
                      path: "assets/icons/Lock glyph.svg",
                      head: "Your account is private",
                      body: "We use your details to secure access to your family’s care information.",
                    ),
                    CustomButton(
                      text: "Continue",
                      onPressed: () => _onContinue(context),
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
