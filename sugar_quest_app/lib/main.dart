import 'package:material_ui/material_ui.dart';
import 'package:sugar_quest_app/core/theme/app_theme.dart';
import 'package:sugar_quest_app/features/splash/presentation/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      home: SplashScreen(),
    );
  }
}
