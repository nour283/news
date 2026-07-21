import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_nav_bar.dart';
import '../cubit/featured_cubit/featured_cubit.dart';
import '../cubit/featured_cubit/featured_state.dart';
import '../cubit/home_cubit/home_cubit.dart';
import '../cubit/home_cubit/home_state.dart';
import '../data/models/home_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<Widget> get _pages => [
    const _HomeView(),
    const _PlaceholderPage(label: 'Explor'),
    const _PlaceholderPage(label: 'Bookmark'),
    const _PlaceholderPage(label: 'Weather'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(child: _pages[_currentIndex]),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AppNavBar(
              items: AppNavBar.defaultItems,
              currentIndex: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => FeaturedCubit()..getFeatured()),
        BlocProvider(create: (_) => HomeCubit()..getTopHeadlines()),
      ],
      child: const _HomeContent(),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 56.h, 20.w, 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning,',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textGrey,
                      ),
                    ),
                    Text(
                      'Ahmed Saber',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Sun 9 April, 2023',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text('☀️', style: TextStyle(fontSize: 24)),
                    SizedBox(width: 6.w),
                    Text(
                      'Sunny 32°C',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: _FeaturedSection()),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Most Popular',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'See More',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        //----------------------------------------------------------------
        BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoadingState) {
              return const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (state is HomeErrorState) {
              return SliverToBoxAdapter(
                child: Center(child: Text(state.message)),
              );
            }
            if (state is HomeSuccessState) {
              final articles = state.homeModel.articles;
              return SliverPadding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 120.h),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _PopularCard(article: articles[index]),
                    childCount: articles.length,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 0.75,
                  ),
                ),
              );
            }
            return const SliverToBoxAdapter(child: SizedBox());
          },
        ),
      ],
    );
  }
}

//-----------------------------------------------------------------------

class _FeaturedSection extends StatelessWidget {
  _FeaturedSection();

  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedCubit, FeaturedState>(
      builder: (context, state) {
        if (state is FeaturedLoadingState) {
          return SizedBox(
            height: 280.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is FeaturedErrorState) {
          return SizedBox(
            height: 280.h,
            child: Center(child: Text(state.message)),
          );
        }

        List<ArticleModel> articles = [];
        int currentPage = 0;

        if (state is FeaturedSuccessState) {
          articles = state.homeModel.articles;
        } else if (state is FeaturedPageChangedState) {
          currentPage = state.currentPage;
          articles = FeaturedCubit.get(context).articles;
        }

        if (articles.isEmpty) return const SizedBox();

        return Column(
          children: [
            SizedBox(
              height: 280.h,
              child: PageView.builder(
                controller: _controller,
                itemCount: articles.length,
                onPageChanged: FeaturedCubit.get(context).onPageChanged,
                itemBuilder: (context, index) =>
                    _FeaturedCard(article: articles[index]),
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                articles.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: i == currentPage ? 16.w : 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: i == currentPage
                        ? AppColors.primary
                        : AppColors.textGrey.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

//---------------------------------------------------
class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.article});
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRouter.article, arguments: article),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              article.urlToImage != null
                  ? Image.network(
                      article.urlToImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.textGrey.withValues(alpha: 0.2),
                      ),
                    )
                  : Container(color: AppColors.textGrey.withValues(alpha: 0.2)),

              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),

              Positioned(
                left: 16.w,
                right: 16.w,
                bottom: 20.h,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        article.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    if (article.author != null)
                      Text(
                        article.author!.split(',').first,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.white.withValues(alpha: 0.85),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PopularCard extends StatelessWidget {
  const _PopularCard({required this.article});
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRouter.article, arguments: article),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: article.urlToImage != null
                ? Image.network(
                    article.urlToImage!,
                    height: 150.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 150.h,
                      color: AppColors.textGrey.withValues(alpha: 0.2),
                    ),
                  )
                : Container(
                    height: 150.h,
                    color: AppColors.textGrey.withValues(alpha: 0.2),
                  ),
          ),
          SizedBox(height: 8.h),

          Text(
            article.title ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 4.h),

          Text(
            article.source?.name ?? '',
            style: TextStyle(fontSize: 12.sp, color: AppColors.textGrey),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
        ),
      ),
    );
  }
}
