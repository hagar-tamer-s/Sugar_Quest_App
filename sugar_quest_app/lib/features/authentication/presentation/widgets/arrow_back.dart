import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class ArrowBack extends StatelessWidget {
  const ArrowBack({super.key, required this.backIconSize});
  final double backIconSize;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: IconButton(
        onPressed: () => Navigator.maybePop(context),
        icon: Icon(
          Icons.arrow_back_rounded,
          color: AppColors.purple,
          size: backIconSize,
        ),
      ),
    );
  }
}
