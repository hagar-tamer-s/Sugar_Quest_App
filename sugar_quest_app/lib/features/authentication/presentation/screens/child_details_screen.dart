import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/age_experience_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_container.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/segmented_option_row.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/step_progress_bar.dart';

class ChildDetailsScreen extends StatefulWidget {
  const ChildDetailsScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 19;

  @override
  State<ChildDetailsScreen> createState() => _ChildDetailsScreenState();
}

class _ChildDetailsScreenState extends State<ChildDetailsScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  DateTime? _selectedDob;
  String? _selectedGender;

  bool get _canContinue =>
      _nameController.text.trim().isNotEmpty && _selectedDob != null;

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDob ?? DateTime(now.year - 7, now.month, now.day),
      firstDate: DateTime(now.year - 18),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() {
      _selectedDob = picked;
      final dd = picked.day.toString().padLeft(2, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      _dobController.text = '$dd / $mm / ${picked.year}';
    });
  }

  AgeGroup _resolveAgeGroup(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    if (age < 5) return AgeGroup.under5;
    if (age <= 8) return AgeGroup.from5To8;
    return AgeGroup.from9To14;
  }

  void _onContinue() {
    if (!_canContinue || _selectedDob == null) return;
    final ageGroup = _resolveAgeGroup(_selectedDob!);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AgeExperienceScreen(
          currentStep: widget.currentStep + 1,
          ageGroup: ageGroup,
        ),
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
                      totalSteps: ChildDetailsScreen.totalSteps,
                      label: "Your child",
                      height: 8,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Tell us about your child",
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
                      "We use the date of birth to choose the right experience automatically.",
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
                      controller: _nameController,
                      hint: "Enter your child’s full name",
                      label: "Child’s full name *",
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _dobController,
                      hint: "DD / MM / YYYY",
                      label: "Date of birth *",
                      readOnly: true,
                      onTap: _pickDob,
                      suffixWidget: const Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.textBody,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SegmentedOptionRow(
                      label: "Gender (optional)",
                      options: const ["Boy", "Girl"],
                      selectedOption: _selectedGender,
                      onSelected: (value) {
                        setState(() {
                          _selectedGender = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _heightController,
                      hint: "Height in cm",
                      label: "Height · Optional",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _weightController,
                      hint: "Weight in kg",
                      label: "Weight · Optional",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    const AuthContainer(
                      path: "assets/icons/Info glyph.svg",
                      head: "Age is calculated automatically",
                      body:
                          "The app picks the suitable experience: under 5, ages 5–8, or ages 9–14.",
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
