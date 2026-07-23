import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/core/widgets/ButtonCustum.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_state.dart';

class StoreDetailsScreen extends StatelessWidget {
  final String storeId;

  const StoreDetailsScreen({required this.storeId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StoresCubit()..fetchStoreDetails(storeId),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            'تفاصيل المتجر',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.bold,
              color: ColorsManager.blackColor,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: ColorsManager.whiteColor,
        ),
        body: SafeArea(
          child: BlocBuilder<StoresCubit, StoresState>(
            builder: (context, state) {
              if (state is StoresLoading || state is StoresInitial) {
                return const Center(
                  child: CircularProgressIndicator(color: ColorsManager.mainColor),
                );
              }

              if (state is StoresError) {
                return Center(child: Text(state.message));
              }

              if (state is StoreDetailsSuccess) {
                final store = state.store;
                return SingleChildScrollView(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 10.h),

                      // Store Logo
                      Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorsManager.surfaceColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            store.logoUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.storefront_rounded,
                              size: 50.sp,
                              color: ColorsManager.mainColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Store Name
                      Text(
                        store.name,
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: ColorsManager.blackColor,
                        ),
                      ),
                      SizedBox(height: 6.h),

                      // Category badge
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: ColorsManager.mainColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          store.categoryName,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: ColorsManager.mainColor,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Store Details Card
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: ColorsManager.cardBackgroundColor,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: ColorsManager.surfaceColor),
                        ),
                        child: Column(
                          children: [
                            _buildInfoRow(
                              icon: Icons.person_outline_rounded,
                              title: 'صاحب المتجر',
                              value: store.ownerName,
                            ),
                            const Divider(height: 24),
                            _buildInfoRow(
                              icon: Icons.location_on_outlined,
                              title: 'العنوان',
                              value: store.location,
                            ),
                            const Divider(height: 24),
                            _buildInfoRow(
                              icon: Icons.star_outline_rounded,
                              title: 'التقييم',
                              value: '${store.rating} / 5.0',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // Description
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          'عن المتجر',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: ColorsManager.blackColor,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        store.description,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: ColorsManager.lightGrayColor,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 32.h),

                      // View Products Button
                      ButtonCustum(
                        textButton: 'عرض جميع منتجات المتجر',
                        prefixIcon: Icon(
                          Icons.grid_view_rounded,
                          color: ColorsManager.whiteColor,
                          size: 20.sp,
                        ),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            NamedRoutesApp.storeProductsScreen,
                            arguments: {
                              'storeId': store.id,
                              'storeName': store.name,
                            },
                          );
                        },
                      ),
                    ],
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

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 22.sp, color: ColorsManager.mainColor),
        SizedBox(width: 12.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            color: ColorsManager.lightGrayColor,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeightHelper.bold,
            color: ColorsManager.blackColor,
          ),
        ),
      ],
    );
  }
}
