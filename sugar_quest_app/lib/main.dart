import 'package:flutter/material.dart';
import 'package:sugar_quest_app/features/parent/presentation/screens/medicine_reminders_screen.dart';

void main() {
  runApp(const SugarQuestApp());
}

class SugarQuestApp extends StatelessWidget {
  const SugarQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sugar Quest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF286D72)),
        scaffoldBackgroundColor: const Color(0xFFF4F8F9),
        useMaterial3: true,
      ),
      home: const MedicineRemindersScreen(),
    );
  }
}
