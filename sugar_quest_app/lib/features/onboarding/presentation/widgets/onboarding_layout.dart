import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/btn.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/widgets/custom_txt_btn.dart';

class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.title,
    required this.highlight,
    required this.description,
    required this.image,
    required this.currentPage,
    required this.buttonText,
    required this.onPressed,
    this.ending = "",
  });

  final String title, highlight, ending, description, image, buttonText;
  final int currentPage;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    spacing: 15,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: CustomTxtBtn(),
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: title),
                            TextSpan(
                              text: highlight,
                              style: const TextStyle(color: AppColors.purple),
                            ),
                            TextSpan(text: ending),
                          ],
                        ),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      Text(
                        description,
                        style: const TextStyle(
                          color: AppColors.textBody,
                          fontSize: 15,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: constraints.maxHeight * 0.45,
                        child: Image.asset(image, fit: BoxFit.contain),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: currentPage == index
                                  ? AppColors.purple
                                  : AppColors.border,
                            ),
                          );
                        }),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Btn(
                          text: buttonText,
                          icon: Icon(
                            Symbols.arrow_forward,
                            weight: 900,
                            size: 20,
                            color: AppColors.white,
                          ),
                          onPressed: onPressed,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
