import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../Core/Utils/app_router.dart';
import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/images_manager.dart';
import 'loading_indicator.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _startFlow();
  }

  void _startFlow() async {
    _controller.forward();
    // TODO : Adjust the duration as needed - currently set to 7 seconds
    await Future.delayed(const Duration(seconds: 7));

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, AppRouter.signInView);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 120),
                  Image.asset(ImagesManager.hungryInWhitePng, height: 50),
                  const SizedBox(height: 60),
                  Image.asset(ImagesManager.burgerPng),
                ],
              ),
            ),
          ),
          const LoadingOverlay(),
        ],
      ),
    );
  }
}
