import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.pinController,
    required this.onResend,
  });

  final TextEditingController pinController;
  final Future<void> Function() onResend;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  Timer? _timer;

  int _start = 30;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();

    setState(() {
      _start = 30;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start <= 1) {
        timer.cancel();

        setState(() {
          _start = 0;
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  Future<void> _resendCode() async {
    if (_start > 0 || _isResending) return;

    setState(() {
      _isResending = true;
    });

    try {
      await widget.onResend();

      if (!mounted) return;

      startTimer();
    } catch (e) {
      debugPrint('Resend failed: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Pinput(
          controller: widget.pinController,
          length: 6,
          defaultPinTheme: PinTheme(
            width: 50,
            height: 50,
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
          ),
          focusedPinTheme: PinTheme(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.purple, width: 2),
            ),
          ),
        ),

        TextButton(
          onPressed: _start == 0 && !_isResending ? _resendCode : null,
          child: Text(
            _isResending
                ? 'Sending...'
                : _start > 0
                ? 'Resend code (${_start}s)'
                : 'Resend code',
          ),
        ),
      ],
    );
  }
}
