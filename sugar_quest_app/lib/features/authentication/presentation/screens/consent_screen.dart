import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/features/authentication/presentation/widgets/arrow_back.dart';

class ConsentScreen extends StatelessWidget {
  const ConsentScreen({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [ArrowBack(backIconSize: 38)],
        ),
      ),
    );
  }
}
