import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/treatment_details_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class DoctorInvitationScreen extends StatefulWidget {
  const DoctorInvitationScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<DoctorInvitationScreen> createState() => _DoctorInvitationScreenState();
}

class _DoctorInvitationScreenState extends State<DoctorInvitationScreen> {
  final TextEditingController _codeController = TextEditingController();

  bool get _canVerify => _codeController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            TreatmentDetailsScreen(currentStep: widget.currentStep + 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ArrowBack(backIconSize: 34),
                    const SizedBox(height: 8),
                    StepProgressBar(
                      currentStep: widget.currentStep,
                      totalSteps: DoctorInvitationScreen.totalSteps,
                      label: "Health details",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Enter your doctor’s code",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Use the verified Doctor ID or invitation code your doctor sent you.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    AuthTextField(
                      controller: _codeController,
                      hint: "Enter the code",
                      label: "Doctor ID or invitation code *",
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Check before connecting",
                      body:
                          "Confirm the doctor’s name and clinic shown after verification.",
                      backgroundColor: AppColors.lavender,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                spacing: 4,
                children: [
                  CustomButton(
                    text: "Verify code",
                    isEnabled: _canVerify,
                    onPressed: _canVerify ? _goNext : null,
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: TextButton(
                      onPressed: _goNext,
                      child: const Text(
                        "Connect later",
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
    );
  }
}
