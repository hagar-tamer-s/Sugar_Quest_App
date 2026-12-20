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
  });
  final TextEditingController controller;
  final String hint;
  final String label;
  final Icon? preIcon;
  final Icon? sufIcon;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: preIcon,
            suffixIcon: sufIcon,
            hintText: hint,
            hintStyle: TextStyle(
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
