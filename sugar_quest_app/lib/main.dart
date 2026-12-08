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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 12, 77, 82)),
        scaffoldBackgroundColor: const Color.fromARGB(255, 101, 10, 170),
        useMaterial3: true,
      ),
      home: MedicineRemindersScreen(),
    );
  }
}
