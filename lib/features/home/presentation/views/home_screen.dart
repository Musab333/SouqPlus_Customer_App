import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/core/utils/app_message.dart';
import 'package:souqplus_customer_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:souqplus_customer_app/features/home/presentation/cubit/home_state.dart';
import 'package:souqplus_customer_app/features/home/presentation/widgets/banner_slider_widget.dart';
import 'package:souqplus_customer_app/features/home/presentation/widgets/category_preview_widget.dart';
import 'package:souqplus_customer_app/features/home/presentation/widgets/product_card_widget.dart';
import 'package:souqplus_customer_app/features/home/presentation/widgets/search_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..fetchHomeData(),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        body: SafeArea(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading || state is HomeInitial) {
                return const Center(
                  child: CircularProgressIndicator(color: ColorsManager.mainColor),
                );
              }

              if (state is HomeError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline_rounded, size: 48.sp, color: ColorsManager.errorColor),
                      SizedBox(height: 12.h),
                      Text(state.message, style: TextStyle(fontSize: 14.sp)),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed: () => context.read<HomeCubit>().fetchHomeData(),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              }

              if (state is HomeSuccess) {
                return RefreshIndicator(
                  color: ColorsManager.mainColor,
                  onRefresh: () => context.read<HomeCubit>().fetchHomeData(),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 12.h),
                        // Top app header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'أهلاً بك 👋',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: ColorsManager.lightGrayColor,
                                    fontWeight: FontWeightHelper.medium,
                                  ),
                                ),
                                Text(
                                  'سوق بلس',
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: ColorsManager.blackColor,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.all(10.w),
                              decoration: BoxDecoration(
                                color: ColorsManager.surfaceColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.notifications_none_rounded,
                                size: 22.sp,
                                color: ColorsManager.blackColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Search Bar
                        const SearchBarWidget(),
                        SizedBox(height: 18.h),

                        // Banner Slider
                        BannerSliderWidget(banners: state.banners),
                        SizedBox(height: 20.h),

                        // Category Preview
                        CategoryPreviewWidget(categories: state.categories),
                        SizedBox(height: 20.h),

                        // Products Section Header
                        Text(
                          'المنتجات المميزة',
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: ColorsManager.blackColor,
                          ),
                        ),
                        SizedBox(height: 12.h),

                        // Responsive Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.72,
                            crossAxisSpacing: 12.w,
                            mainAxisSpacing: 12.h,
                          ),
                          itemCount: state.products.length,
                          itemBuilder: (context, index) {
                            final product = state.products[index];
                            return ProductCardWidget(
                              product: product,
                              onAddToCart: () {
                                AppMessage.showSuccessDialog(
                                  context,
                                  message: 'تمت إضافة "${product.name}" إلى السلة',
                                );
                              },
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
