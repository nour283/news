import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';

class NavBarItem {
  const NavBarItem({required this.icon, required this.label});
  final String icon;
  final String label;
}

class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<NavBarItem> defaultItems = [
    NavBarItem(icon: AppAssets.iconHome, label: 'Home'),
    NavBarItem(icon: AppAssets.iconExplore, label: 'Explor'),
    NavBarItem(icon: AppAssets.iconBookmark, label: 'Bookmark'),
    NavBarItem(icon: AppAssets.iconWeather, label: 'Weather'),
  ];

  final List<NavBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, bottomInset + 12.h),
      decoration: BoxDecoration(
        color: AppColors.navBarBg,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28.r),
          topRight: Radius.circular(28.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final item = items[i];
          final active = i == currentIndex;

          return GestureDetector(
            onTap: () => onTap(i),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              padding: active
                  ? EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h)
                  : EdgeInsets.all(12.w),
              decoration: active
                  ? BoxDecoration(
                      color: AppColors.textDark,
                      borderRadius: BorderRadius.circular(50.r),
                    )
                  : null,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    item.icon,
                    width: 30.w,
                    height: 30.w,
                    color: active ? AppColors.white : AppColors.textDark,
                  ),
                  if (active) ...[
                    SizedBox(width: 6.w),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
