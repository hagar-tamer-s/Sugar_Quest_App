import 'dart:async';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<Offset> _logoAnimation;
  late Animation<double> _textAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _logoAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -0.10),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _textAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
    );

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _controller.forward();
      }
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
      backgroundColor: Color(0xffFEF9F3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SlideTransition(
              position: _logoAnimation,
              child: Image.asset(
                "assets/images/logo.png",
                width: 358,
                height: 217,
              ),
            ),

            FadeTransition(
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
                            color: Color(0xff8050C5),
                          ),
                        ),
                        TextSpan(
                          text: " Quest",
                          style: TextStyle(
                            fontSize: 38,
                            fontFamily: 'SF UI Display',
                            fontWeight: FontWeight.w600,
                            color: Color(0xffF2B51B),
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
                      color: Color(0xff62596A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
