import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/doctor_connection_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/option_radio_card.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class DiabetesDetailsScreen extends StatefulWidget {
  const DiabetesDetailsScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<DiabetesDetailsScreen> createState() => _DiabetesDetailsScreenState();
}

class _DiabetesDetailsScreenState extends State<DiabetesDetailsScreen> {
  static const List<String> _types = [
    "Type 1 diabetes",
    "Type 2 diabetes",
  ];

  String? _selectedType;
  final TextEditingController _diagnosisDateController =
      TextEditingController();
  DateTime? _diagnosisDate;

  bool get _canContinue => _selectedType != null && _diagnosisDate != null;

  @override
  void dispose() {
    _diagnosisDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDiagnosisDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _diagnosisDate ?? now,
      firstDate: DateTime(now.year - 18),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() {
      _diagnosisDate = picked;
      final dd = picked.day.toString().padLeft(2, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      _diagnosisDateController.text = '$dd / $mm / ${picked.year}';
    });
  }

  void _onContinue() {
    if (!_canContinue) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DoctorConnectionScreen(currentStep: widget.currentStep + 1),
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
                      totalSteps: DiabetesDetailsScreen.totalSteps,
                      label: "Health details",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Diabetes details",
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
                      "This helps us set up the app around your child’s care plan.",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textBody,
                        height: 1.46,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Type of diabetes",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Column(
                      spacing: 12,
                      children: _types.map((type) {
                        return OptionRadioCard(
                          title: type,
                          isSelected: _selectedType == type,
                          onTap: () {
                            setState(() {
                              _selectedType = type;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _diagnosisDateController,
                      hint: "DD / MM / YYYY",
                      label: "Date of diagnosis *",
                      readOnly: true,
                      onTap: _pickDiagnosisDate,
                      suffixWidget: const Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.textBody,
                        size: 20,
                      ),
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
