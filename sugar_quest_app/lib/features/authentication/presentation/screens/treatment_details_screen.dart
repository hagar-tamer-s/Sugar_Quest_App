import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/segmented_option_row.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class TreatmentDetailsScreen extends StatefulWidget {
  const TreatmentDetailsScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<TreatmentDetailsScreen> createState() => _TreatmentDetailsScreenState();
}

class _TreatmentDetailsScreenState extends State<TreatmentDetailsScreen> {
  String? _usesInsulin = "Yes";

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
                      totalSteps: TreatmentDetailsScreen.totalSteps,
                      label: "Health details",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Treatment details",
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
                      "Answer according to your child’s current care plan.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SegmentedOptionRow(
                      label: "Does your child currently use insulin?",
                      options: const ["Yes", "No"],
                      selectedOption: _usesInsulin,
                      onSelected: (value) {
                        setState(() {
                          _usesInsulin = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Type 1 care varies",
                      body:
                          "Only enter details that are part of your child’s confirmed medical plan.",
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
                isEnabled: _usesInsulin != null,
                onPressed: _usesInsulin != null ? () {} : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
