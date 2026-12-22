import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/core/widgets/custom_button.dart';
import 'package:sugar_quest_app/features/authentication/presentation/screens/set_new_password_screen.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/otp_input.dart';

class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});

  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _isCodeComplete = false;

  @override
  void initState() {
    super.initState();
    _pinController.addListener(_onPinChanged);
  }

  void _onPinChanged() {
    final complete = _pinController.text.trim().length == 6;
    if (complete != _isCodeComplete) {
      setState(() {
        _isCodeComplete = complete;
      });
    }
  }

  @override
  void dispose() {
    _pinController.removeListener(_onPinChanged);
    _pinController.dispose();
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
                "Enter verification code",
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
                "We’ve sent a 6-digit code to your email address. Enter it below to continue.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textBody,
                ),
              ),
              const SizedBox(height: 24),
              OtpInput(pinController: _pinController, onResend: () async {}),
              const SizedBox(height: 16),
              CustomButton(
                text: "Verify code",
                isEnabled: _isCodeComplete,
                onPressed: _isCodeComplete
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SetNewPasswordScreen(),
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
