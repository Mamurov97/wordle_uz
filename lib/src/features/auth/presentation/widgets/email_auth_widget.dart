import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wordle_uz/src/core/theme/app_theme.dart';
import 'package:wordle_uz/src/features/auth/presentation/providers/auth_providers.dart';

/// A widget for email authentication.
class EmailAuthWidget extends HookConsumerWidget {
  /// Creates a new instance of [EmailAuthWidget].
  const EmailAuthWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final isSignUp = useState(false);
    final obscurePassword = useState(true);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.emptyTileGradient,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email manzili',
                  hintText: 'example@gmail.com',
                  prefixIcon: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(8),
                    decoration: AppTheme.getGradientDecoration(
                      AppTheme.primaryGradient,
                      borderRadius: 8,
                    ),
                    child: const Icon(
                      Icons.email,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  labelStyle: TextStyle(
                    color: AppTheme.primaryColor.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email manzilini kiriting';
                  }

                  final emailRegex =
                      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                  if (!emailRegex.hasMatch(value.trim())) {
                    return "To'g'ri email manzilini kiriting";
                  }

                  return null;
                },
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.emptyTileGradient,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: 'Parol',
                  hintText: 'Kamida 6 ta belgi',
                  prefixIcon: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.all(8),
                    decoration: AppTheme.getGradientDecoration(
                      AppTheme.secondaryGradient,
                      borderRadius: 8,
                    ),
                    child: const Icon(
                      Icons.lock,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  suffixIcon: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: () => obscurePassword.value = !obscurePassword.value,
                      icon: Icon(
                        obscurePassword.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  labelStyle: TextStyle(
                    color: AppTheme.primaryColor.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                obscureText: obscurePassword.value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Parolni kiriting';
                  }

                  if (value.length < 6) {
                    return "Parol kamida 6 ta belgidan iborat bo'lishi kerak";
                  }

                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: AppTheme.getGradientDecoration(
                AppTheme.primaryGradient,
                borderRadius: 16,
              ),
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    if (isSignUp.value) {
                      ref
                          .read(authStateNotifierProvider.notifier)
                          .signUpWithEmailAndPassword(
                            emailController.text.trim(),
                            passwordController.text,
                          );
                    } else {
                      ref
                          .read(authStateNotifierProvider.notifier)
                          .signInWithEmailAndPassword(
                            emailController.text.trim(),
                            passwordController.text,
                          );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  isSignUp.value ? "Ro'yxatdan o'tish" : 'Kirish',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.secondaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextButton(
                onPressed: () => isSignUp.value = !isSignUp.value,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text(
                  isSignUp.value
                      ? 'Hisobingiz bormi? Kirish'
                      : "Hisobingiz yo'qmi? Ro'yxatdan o'ting",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.successColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.successColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: AppTheme.getGradientDecoration(
                      AppTheme.successGradient,
                      borderRadius: 6,
                    ),
                    child: const Icon(
                      Icons.info,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Email orqali tizimga kirib, reytingda ishtirok eting',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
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
