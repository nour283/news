import 'package:flutter/material.dart';

import '../../../core/router/app_router.dart';

class OnboardingViewModel extends ChangeNotifier {
  void onExplore(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRouter.home);
  }
}
