import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';

/// A reusable filled button that matches the Figma "Large / Filled" spec:
/// - Width : Hug (145 px design)   → uses intrinsic width by default
/// - Height: Hug (56 px design)    → 56.h
/// - Radius: 128 px                → fully rounded pill
/// - Padding: 16 top/bottom, 24 left/right
/// - Gap between label and icon: 8 px
/// - Icon-Right: true (optional), Icon-Left: false
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor = AppColors.primary,
    this.foregroundColor = AppColors.white,
    this.trailingIcon = Icons.arrow_forward,
    this.showTrailingIcon = true,
    this.fullWidth = false,
  });

  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData trailingIcon;
  final bool showTrailingIcon;

  /// Set to true to stretch the button to full available width.
  /// Defaults to false — button wraps its content (pill shape, centred).
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: 0,
        // Figma: radius 128 → fully pill-shaped
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(128.r),
        ),
        // Figma padding: T16 R24 B16 L24
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
        // Figma height: 56 px
        minimumSize: Size(0, 56.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          if (showTrailingIcon) ...[
            // Figma gap: 8 px
            SizedBox(width: 8.w),
            Icon(trailingIcon, size: 18.sp),
          ],
        ],
      ),
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
