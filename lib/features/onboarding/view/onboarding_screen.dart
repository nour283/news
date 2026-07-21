import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../viewmodel/onboarding_viewmodel.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<OnboardingViewModel>();
    final size = MediaQuery.of(context).size;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // White card takes ~42% of screen height
    const cardRatio = 0.42;
    final cardHeight = size.height * cardRatio;

    return Scaffold(
      body: Stack(
        children: [
          // ── 1. Gradient background ───────────────────────────────────
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.gradientDark, AppColors.gradientLight],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // ── 2. Buildings image — positioned just above card ──────────
          Positioned(
            left: 0,
            right: 0,
            bottom: cardHeight - 32, // overlap into card slightly
            height: size.height * 0.65,
            child: Image.asset(
              AppAssets.onboardingHero,
              fit: BoxFit.fitWidth,
              alignment: Alignment.bottomCenter,
              gaplessPlayback: true,
            ),
          ),

          // ── 3. White card at bottom ──────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.r),
                  topRight: Radius.circular(32.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 32,
                    offset: const Offset(0, -8),
                  ),
                ],
              ),
              padding: EdgeInsets.fromLTRB(
                24.w,
                36.h,
                24.w,
                (bottomPadding > 0 ? bottomPadding : 24.h) + 24.h,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Get The Latest News\nAnd Updates',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'From Politics to Entertainment: Your One-Stop Source for '
                    'Comprehensive Coverage of the Latest News and Developments '
                    'Across the Glob will be right on your hand.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textGrey,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  AppButton(
                    label: 'Explore',
                    onPressed: () => vm.onExplore(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
