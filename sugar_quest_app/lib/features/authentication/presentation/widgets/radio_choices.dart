import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class RadioChoices<T> extends StatelessWidget {
  const RadioChoices({
    super.key,
    required this.title,
    required this.value,
    this.groupValue,
    required this.onChanged,
  });
  final String title;
  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.lavender : AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          width: 2,
          color: isSelected ? AppColors.purple : AppColors.border,
        ),
      ),
      child: RadioListTile<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        controlAffinity: ListTileControlAffinity.trailing,
        activeColor: AppColors.purple,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
