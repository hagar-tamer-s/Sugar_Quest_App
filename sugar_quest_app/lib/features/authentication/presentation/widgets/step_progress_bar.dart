import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';

class StepProgressBar extends StatelessWidget {
  const StepProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.label,
    this.height = 6,
  });

  final int currentStep;
  final int totalSteps;
  final String? label;
  final double height;

  @override
  Widget build(BuildContext context) {
    final double target = (currentStep / totalSteps).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              label!,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: AppColors.purple,
              ),
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(height),
          child: Container(
            height: height,
            width: double.infinity,
            color: AppColors.purple.withOpacity(0.15),
            child: TweenAnimationBuilder<double>(
              tween: Tween(
                begin: ((currentStep - 1) / totalSteps).clamp(0.0, 1.0),
                end: target,
              ),
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut,
              builder: (context, value, _) {
                return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: value,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        borderRadius: BorderRadius.circular(height),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
