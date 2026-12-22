import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/consent_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/option_radio_card.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class RelationWithChild extends StatefulWidget {
  const RelationWithChild({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<RelationWithChild> createState() => _RelationWithChildState();
}

class _RelationWithChildState extends State<RelationWithChild> {
  static const List<String> _options = [
    "Mother",
    "Father",
    "Legal guardian",
    "Authorized caregiver",
  ];

  String? _selectedRelation;

  void _onContinue() {
    if (_selectedRelation == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConsentScreen(currentStep: widget.currentStep + 1),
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
                      totalSteps: RelationWithChild.totalSteps,
                      label: "Your account",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "What’s your relationship to the child?",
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
                      "This helps us understand who is responsible for the account.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Column(
                      spacing: 12,
                      children: _options.map((option) {
                        return OptionRadioCard(
                          title: option,
                          isSelected: _selectedRelation == option,
                          onTap: () {
                            setState(() {
                              _selectedRelation = option;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Account responsibility",
                      body:
                          "You confirm that you are authorized to manage this child’s account.",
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
                text: "Continue",
                isEnabled: _selectedRelation != null,
                onPressed: _selectedRelation != null ? _onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
