import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/doctor_invitation_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/treatment_details_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/option_radio_card.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class DoctorConnectionScreen extends StatefulWidget {
  const DoctorConnectionScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<DoctorConnectionScreen> createState() => _DoctorConnectionScreenState();
}

class _DoctorConnectionScreenState extends State<DoctorConnectionScreen> {
  bool? _connectNow;

  void _onContinue() {
    if (_connectNow == null) return;
    if (_connectNow!) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              DoctorInvitationScreen(currentStep: widget.currentStep + 1),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              TreatmentDetailsScreen(currentStep: widget.currentStep + 2),
        ),
      );
    }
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
                      totalSteps: DoctorConnectionScreen.totalSteps,
                      label: "Health details",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Connect your doctor",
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
                      "Link your account to a verified clinician now or later.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    OptionRadioCard(
                      title: "Yes, connect my doctor",
                      subtitle: "I have a verified Doctor ID or invitation code",
                      isSelected: _connectNow == true,
                      onTap: () {
                        setState(() {
                          _connectNow = true;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    OptionRadioCard(
                      title: "No, I’ll connect later",
                      subtitle: "Continue setup without assigning a doctor",
                      isSelected: _connectNow == false,
                      onTap: () {
                        setState(() {
                          _connectNow = false;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "No automatic assignment",
                      body:
                          "A doctor is linked only after a valid ID or invitation is verified.",
                      backgroundColor: AppColors.lavender,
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
                isEnabled: _connectNow != null,
                onPressed: _connectNow != null ? _onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
