import 'package:flutter/material.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/screens/care_mode.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/screens/parent_connection.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/screens/quests_cat.dart';

class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({super.key});

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: _controller,
      children: [
        CareMode(controller: _controller),
        QuestsCat(controller: _controller),
        ParentConnection(),
      ],
    );
  }
}
