import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
    this.preIcon,
    this.sufIcon,
    this.prefixWidget,
    this.suffixWidget,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
  });
  final TextEditingController controller;
  final String hint;
  final String label;
  final Icon? preIcon;
  final Icon? sufIcon;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool obscureText;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          onChanged: onChanged,
          readOnly: readOnly,
          onTap: onTap,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            fontFamily: 'Poppins',
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            prefixIcon: prefixWidget ?? preIcon,
            suffixIcon: suffixWidget ?? sufIcon,
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w400,
              fontFamily: 'Poppins',
              color: AppColors.textBody,
            ),
          ),
        ),
      ],
    );
  }
}
