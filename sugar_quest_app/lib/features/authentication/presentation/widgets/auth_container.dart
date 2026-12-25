import 'package:flutter/widgets.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:svg_flutter/svg.dart';

class AuthContainer extends StatelessWidget {
  const AuthContainer({
    super.key,
    required this.path,
    required this.head,
    required this.body,
    this.backgroundColor = AppColors.lavender,
  });
  final String path;
  final String head;
  final String body;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: backgroundColor,
      ),
      padding: const EdgeInsets.all(16),

      child: Column(
        spacing: 6,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(path, height: 24, width: 24),
          Text(
            head,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            body,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: AppColors.textBody,
            ),
          ),
        ],
      ),
    );
  }
}
