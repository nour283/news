import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/article/view/article_screen.dart';
import '../../features/home/data/models/home_model.dart';
import '../../features/home/view/home_screen.dart';
import '../../features/onboarding/view/onboarding_screen.dart';
import '../../features/onboarding/viewmodel/onboarding_viewmodel.dart';
import '../../features/splash/view/splash_screen.dart';
import '../../features/splash/viewmodel/splash_viewmodel.dart';

/// Central route registry for the app.
/// Each route wraps its screen in its own ChangeNotifierProvider so the
/// provider is always in the same sub-tree as the screen, regardless of
/// how MaterialApp builds named routes.
class AppRouter {
  AppRouter._();

  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String article = '/article';

  static Map<String, WidgetBuilder> get routes => {
    splash: (_) => ChangeNotifierProvider(
      create: (_) => SplashViewModel(),
      child: const SplashScreen(),
    ),
    onboarding: (_) => ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: const OnboardingScreen(),
    ),
    home: (_) => const HomeScreen(),
    article: (context) {
      final art = ModalRoute.of(context)!.settings.arguments as ArticleModel;
      return ArticleScreen(article: art);
    },
  };
}
