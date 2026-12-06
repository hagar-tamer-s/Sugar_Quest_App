import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image.asset("assets/images/logo.png"),
            RichText(
              text: TextSpan(
                text: "Sugar",
                children: [TextSpan(text: "Quest")],
              ),
            ),
            Text("Every day is a new adventure"),
          ],
        ),
      ),
    );
  }
}
