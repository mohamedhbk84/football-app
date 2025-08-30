import 'package:flutter/material.dart';
import 'package:football_voice_app/core/app_image.dart';
import '../../core/app_router.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // انشاء Animation للظهور تدريجيًا
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    // الانتقال بعد 3 ثواني
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        AppRouterDelegate.of(context).go(AppRoute.login);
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
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                AppImages.logo,
                height: size.height * 0.15,
                width: size.height * 0.15,
              ),
              const SizedBox(height: 16),
              Text(
                'Football App',
                style: AppTextStyles.heading1.copyWith(fontSize: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
