import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/consent_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/radio_choices.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

enum Relationship { mother, father, legalGuardian, caregiver }

Relationship? selectedRelationship;

class RelationWithChild extends StatefulWidget {
  const RelationWithChild({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 5;

  @override
  State<RelationWithChild> createState() => _RelationWithChildState();
}

class _RelationWithChildState extends State<RelationWithChild> {
  void _onContinue(BuildContext context) {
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              ArrowBack(backIconSize: 38),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  spacing: 17,
                  children: [
                    StepProgressBar(
                      currentStep: widget.currentStep,
                      totalSteps: RelationWithChild.totalSteps,
                      label: "Your account",
                    ),
                    Text(
                      "What’s your relationship to the child?",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "This helps us understand who is responsible for the account.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                      ),
                    ),
                    RadioChoices<Relationship>(
                      title: 'Mother',
                      value: Relationship.mother,
                      groupValue: selectedRelationship,
                      onChanged: (value) {
                        setState(() {
                          selectedRelationship = value;
                        });
                      },
                    ),
                    RadioChoices<Relationship>(
                      title: 'Father',
                      value: Relationship.father,
                      groupValue: selectedRelationship,
                      onChanged: (value) {
                        setState(() {
                          selectedRelationship = value;
                        });
                      },
                    ),
                    RadioChoices<Relationship>(
                      title: 'Legal Guardian',
                      value: Relationship.legalGuardian,
                      groupValue: selectedRelationship,
                      onChanged: (value) {
                        setState(() {
                          selectedRelationship = value;
                        });
                      },
                    ),
                    RadioChoices<Relationship>(
                      title: 'Authorized caregiver',
                      value: Relationship.caregiver,
                      groupValue: selectedRelationship,
                      onChanged: (value) {
                        setState(() {
                          selectedRelationship = value;
                        });
                      },
                    ),
                    AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Account responsibility",
                      body: "You confirm that you are authorized to manage this child’s account.",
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
