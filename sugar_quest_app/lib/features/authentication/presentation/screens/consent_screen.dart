import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/emergency_contact_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/consent_option_card.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/legal_link_card.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  bool _healthDataConsent = false;
  bool _parentAuthConfirmed = false;

  bool get _canContinue => _healthDataConsent && _parentAuthConfirmed;

  void _showLegalSheet(String title, String content) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  content,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textBody,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                CustomButton(
                  text: "Close",
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onContinue() {
    if (!_canContinue) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            EmergencyContactScreen(currentStep: widget.currentStep + 1),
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
                      totalSteps: ConsentScreen.totalSteps,
                      label: "Your account",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Your consent matters",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Review how Sugar Quest protects your family.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                      ),
                    ),
                    const SizedBox(height: 24),
                    LegalLinkCard(
                      title: "Terms & Conditions",
                      description: "Read the terms before continuing",
                      onTap: () => _showLegalSheet(
                        "Terms & Conditions",
                        "Sugar Quest is designed to support family diabetes management alongside your clinician’s care plan.",
                      ),
                    ),
                    const SizedBox(height: 12),
                    LegalLinkCard(
                      title: "Privacy Policy",
                      description: "Understand how personal information is used",
                      onTap: () => _showLegalSheet(
                        "Privacy Policy",
                        "Your family’s health data is encrypted and shared only with people or clinicians you explicitly authorize.",
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConsentOptionCard(
                      title:
                          "I agree to the processing of my child’s health information.",
                      description:
                          "Required to enable and manage health features.",
                      isSelected: _healthDataConsent,
                      onTap: () {
                        setState(() {
                          _healthDataConsent = !_healthDataConsent;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    ConsentOptionCard(
                      title:
                          "I confirm I am authorized to create and manage this child’s account.",
                      description: "As the child’s parent or legal guardian.",
                      isSelected: _parentAuthConfirmed,
                      onTap: () {
                        setState(() {
                          _parentAuthConfirmed = !_parentAuthConfirmed;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Nothing is selected for you",
                      body: "Review each item and give your consent explicitly.",
                      backgroundColor: AppColors.beige,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: CustomButton(
                text: "Agree & continue",
                isEnabled: _canContinue,
                onPressed: _canContinue ? _onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
