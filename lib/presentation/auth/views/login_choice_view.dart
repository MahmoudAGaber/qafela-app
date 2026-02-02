import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/routes.dart';

class LoginChoiceScreen extends StatelessWidget {
  const LoginChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.cardTheme.color ?? theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                color: Colors.black.withValues(alpha: 0.26),
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/Logo.jpg",
                width: 90,
                height: 90,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              Text(
                "مرحباً بك",
                style: getBoldStyle(
                  fontSize: FontSize.s24,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "انضم إلى مغامرة الجوائز والإثارة",
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 24),

              // زر تسجيل الدخول
              ElevatedButton.icon(
                onPressed: () {
                  context.push(Routes.login);
                },
                icon: const Icon(Icons.login),
                label: const Text("تسجيل الدخول"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // زر إنشاء حساب جديد
              OutlinedButton(
                onPressed: () {
                  context.push(Routes.register);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  side: BorderSide(color: theme.colorScheme.primary),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("تسجيل حساب جديد"),
              ),
              const SizedBox(height: 16),
              Text(
                "بالمتابعة، أنت توافق على الشروط والأحكام",
                style: getRegularStyle(
                  fontSize: FontSize.s12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}
