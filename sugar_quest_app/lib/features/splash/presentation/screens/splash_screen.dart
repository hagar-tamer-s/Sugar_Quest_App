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
  late Animation<double> _logoScaleAnimation;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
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
            ),
          ],
        ),
      ),
    );
  }
}
