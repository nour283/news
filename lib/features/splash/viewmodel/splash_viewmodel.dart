import 'package:flutter/material.dart';

class SplashViewModel extends ChangeNotifier {
  Future<void> init(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    if (!context.mounted) return;

    Navigator.pushReplacementNamed(context, '/onboarding');
  }
}
