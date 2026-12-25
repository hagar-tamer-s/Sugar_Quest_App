import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/child_details_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class EmergencyContactScreen extends StatefulWidget {
  const EmergencyContactScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<EmergencyContactScreen> createState() => _EmergencyContactScreenState();
}

class _EmergencyContactScreenState extends State<EmergencyContactScreen> {
  final TextEditingController _primaryPhoneController = TextEditingController();
  final TextEditingController _altNameController = TextEditingController();
  final TextEditingController _altPhoneController = TextEditingController();
  final TextEditingController _relationController = TextEditingController();

  bool get _canContinue => _primaryPhoneController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _primaryPhoneController.dispose();
    _altNameController.dispose();
    _altPhoneController.dispose();
    _relationController.dispose();
    super.dispose();
  }

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ChildDetailsScreen(currentStep: widget.currentStep + 1),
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
                      totalSteps: EmergencyContactScreen.totalSteps,
                      label: "Your account",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Emergency contact details",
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
                      "Add another trusted person in case we can’t reach you.",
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
                      controller: _primaryPhoneController,
                      hint: "+20 10 1234 5678",
                      label: "Primary phone number *",
                      keyboardType: TextInputType.phone,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _altNameController,
                      hint: "Full name",
                      label: "Alternative contact name · Optional",
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _altPhoneController,
                      hint: "Phone number",
                      label: "Alternative contact phone · Optional",
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _relationController,
                      hint: "e.g. Grandparent, caregiver",
                      label: "Relationship to child · Optional",
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "How this contact is used",
                      body:
                          "Emergency contacts are only used if urgent care alerts cannot reach you.",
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
                    text: "Continue",
                    isEnabled: _canContinue,
                    onPressed: _canContinue ? _goNext : null,
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: TextButton(
                      onPressed: _goNext,
                      child: const Text(
                        "Skip for now",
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
