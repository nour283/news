import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../home/data/models/home_model.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [

          SliverToBoxAdapter(
            child: Stack(
              children: [
      
                SizedBox(
                  height: 320.h,
                  width: double.infinity,
                  child: article.urlToImage != null
                      ? Image.network(
                          article.urlToImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: AppColors.textGrey.withValues(alpha: 0.2),
                          ),
                        )
                      : Container(
                          color: AppColors.textGrey.withValues(alpha: 0.2),
                        ),
                ),

             
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 32.h,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28.r),
                      ),
                    ),
                  ),
                ),

          
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 8.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CircleButton(
                            icon: Icons.arrow_back,
                            onTap: () => Navigator.pop(context),
                          ),
                          Row(
                            children: [
                              _CircleButton(
                                icon: Icons.bookmark_outline,
                                onTap: () {},
                              ),
                              SizedBox(width: 10.w),
                              _CircleButton(
                                icon: Icons.share_outlined,
                                onTap: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Content ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title
                  Text(
                    article.title ?? '',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // author + date
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16.r,
                        backgroundColor:
                            AppColors.textGrey.withValues(alpha: 0.2),
                        child: Icon(
                          Icons.person,
                          size: 18.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        article.author?.split(',').first ?? 'Unknown',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        '· ${_formatDate(article.publishedAt)}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // description
                  if (article.description != null) ...[
                    Text(
                      article.description!,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: AppColors.textDark,
                        height: 1.7,
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],

                  // content
                  if (article.content != null)
                    Text(
                      _cleanContent(article.content!),
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: AppColors.textDark,
                        height: 1.7,
                      ),
                    ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? iso) {
    if (iso == null) return '';
    try {
      final dt = DateTime.parse(iso);
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return '';
    }
  }

  String _cleanContent(String content) {
    // remove the "[+XXXX chars]" suffix from NewsAPI
    return content.replaceAll(RegExp(r'\[.*?\]'), '').trim();
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.w,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.85),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20.sp, color: AppColors.textDark),
      ),
    );
  }
}
