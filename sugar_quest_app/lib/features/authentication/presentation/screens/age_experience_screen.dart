import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/diabetes_details_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

enum AgeGroup { under5, from5To8, from9To14 }

class AgeExperienceScreen extends StatelessWidget {
  const AgeExperienceScreen({
    super.key,
    required this.currentStep,
    required this.ageGroup,
  });

  final int currentStep;
  final AgeGroup ageGroup;
  static const int totalSteps = 19;

  String get _title => switch (ageGroup) {
        AgeGroup.under5 => "A parent-led experience",
        AgeGroup.from5To8 => "A playful child experience",
        AgeGroup.from9To14 => "More independence, with support",
      };

  String get _subtitle => switch (ageGroup) {
        AgeGroup.under5 =>
          "For children under 5, you manage care and daily routines.",
        AgeGroup.from5To8 =>
          "For ages 5–8, your child gets a simple, visual interface.",
        AgeGroup.from9To14 =>
          "For ages 9–14, the experience supports growing independence.",
      };

  String get _firstCardHead => switch (ageGroup) {
        AgeGroup.under5 => "Parent-led setup",
        AgeGroup.from5To8 => "Age-appropriate child mode",
        AgeGroup.from9To14 => "Age-appropriate child mode",
      };

  String get _firstCardBody => switch (ageGroup) {
        AgeGroup.under5 =>
          "Your child doesn’t need a separate interface at this age.",
        AgeGroup.from5To8 =>
          "Big touch targets, simple tasks, friendly animal companions and parent-supervised actions.",
        AgeGroup.from9To14 =>
          "Clear tasks and progress, with parental oversight for health-related actions.",
      };

  String get _secondCardHead => switch (ageGroup) {
        AgeGroup.under5 => "Care managed by parent",
        AgeGroup.from5To8 => "Child mode · Ages 5–8",
        AgeGroup.from9To14 => "Child mode · Ages 9–14",
      };

  String get _secondCardBody => switch (ageGroup) {
        AgeGroup.under5 =>
          "You manage routines, tasks and medical information.",
        AgeGroup.from5To8 => "Selected automatically from the date of birth.",
        AgeGroup.from9To14 => "Selected automatically from the date of birth.",
      };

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
                      currentStep: currentStep,
                      totalSteps: totalSteps,
                      label: "Your child",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _title,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _subtitle,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    AuthContainer(
                      path: "assets/icons/Check glyph.svg",
                      head: _firstCardHead,
                      body: _firstCardBody,
                      backgroundColor: AppColors.lavender,
                    ),
                    const SizedBox(height: 16),
                    AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: _secondCardHead,
                      body: _secondCardBody,
                      backgroundColor: AppColors.lavender,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: CustomButton(
                text: "Continue to diabetes details",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DiabetesDetailsScreen(currentStep: currentStep + 1),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
