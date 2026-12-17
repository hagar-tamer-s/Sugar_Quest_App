import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sugar_quest_app/core/utils/app_colors.dart';
import 'package:sugar_quest_app/features/onboarding/presentation/screens/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<Offset> _logoAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _logoScaleAnimation;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _logoAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -0.15),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _logoScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.76,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _textAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _controller.forward();
      }
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _logoScaleAnimation,
              child: SlideTransition(
                position: _logoAnimation,
                child: Image.asset(
                  "assets/images/logo.png",
                  width: 330,
                  height: 183,
                ),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -25),
              child: FadeTransition(
                opacity: _textAnimation,
                child: Column(
                  spacing: 15,
                  children: [
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "Sugar",
                            style: TextStyle(
                              fontSize: 38,
                              fontFamily: 'SF UI Display',
                              fontWeight: FontWeight.w600,
                              color: AppColors.purple,
                            ),
                          ),
                          TextSpan(
                            text: " Quest",
                            style: TextStyle(
                              fontSize: 38,
                              fontFamily: 'SF UI Display',
                              fontWeight: FontWeight.w600,
                              color: AppColors.gold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Text(
                      "Every day is a new adventure",
                      style: TextStyle(
                        fontFamily: 'SF UI Display',
                        fontSize: 16,

                        fontWeight: FontWeight.w300,
                        color: AppColors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
