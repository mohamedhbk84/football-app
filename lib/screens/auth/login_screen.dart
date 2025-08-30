import 'package:flutter/material.dart';
import 'package:football_voice_app/core/app_image.dart';
import 'package:provider/provider.dart';
import '../../services/auth_service.dart';
import '../../widgets/primary_button.dart';
import '../../core/app_router.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthService>();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                'تسجيل الدخول',
                style: AppTextStyles.heading1.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              const Text(
                'سجل دخولك بحساب Google للمتابعة',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyText,
              ),
              const SizedBox(height: 32),
              Image.asset(
                AppImages.logo,
                height: size.height * 0.15,
                width: size.height * 0.15,
              ),
              const Spacer(),
              PrimaryButton(
                text: auth.signedIn ? 'تم تسجيل الدخول ✅' : 'تسجيل الدخول بحساب Google',
                onPressed: auth.signedIn
                    ? null
                    : () async {
                  await context.read<AuthService>().signInWithGoogle();
                  if (context.mounted) {
                    AppRouterDelegate.of(context).go(AppRoute.matches);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => AppRouterDelegate.of(context).go(AppRoute.matches),
                child: const Text(
                  'تخطي الآن',
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
