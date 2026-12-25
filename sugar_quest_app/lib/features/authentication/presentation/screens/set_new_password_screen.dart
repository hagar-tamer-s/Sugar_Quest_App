import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/password_updated_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/auth_text_field.dart';
import 'package:svg_flutter/svg.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  bool get _canSubmit =>
      _passwordController.text.isNotEmpty &&
      _confirmController.text.isNotEmpty &&
      _passwordController.text == _confirmController.text;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ArrowBack(backIconSize: 34),
              const SizedBox(height: 8),
              Center(
                child: Image.asset(
                  "assets/images/logo.png",
                  height: 107,
                  width: 240,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Set new password",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Create a new password for your parent account.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBody,
                ),
              ),
              const SizedBox(height: 24),
              AuthTextField(
                controller: _passwordController,
                hint: "Enter a new password",
                label: "New password *",
                obscureText: _obscurePassword,
                onChanged: (_) => setState(() {}),
                prefixWidget: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    "assets/icons/Lock glyph.svg",
                    width: 24,
                    height: 24,
                  ),
                ),
                suffixWidget: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.textBody,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AuthTextField(
                controller: _confirmController,
                hint: "Re-enter your new password",
                label: "Confirm new password *",
                obscureText: _obscureConfirm,
                onChanged: (_) => setState(() {}),
                prefixWidget: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    "assets/icons/Lock glyph.svg",
                    width: 24,
                    height: 24,
                  ),
                ),
                suffixWidget: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureConfirm = !_obscureConfirm;
                    });
                  },
                  icon: Icon(
                    _obscureConfirm
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.textBody,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: "Save new password",
                isEnabled: _canSubmit,
                onPressed: _canSubmit
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PasswordUpdatedScreen(),
                          ),
                        );
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
