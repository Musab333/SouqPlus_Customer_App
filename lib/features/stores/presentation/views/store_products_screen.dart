import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/core/utils/app_message.dart';
import 'package:souqplus_customer_app/features/home/presentation/widgets/product_card_widget.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_state.dart';

class StoreProductsScreen extends StatelessWidget {
  final String storeId;
  final String storeName;

  const StoreProductsScreen({
    required this.storeId,
    required this.storeName,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StoresCubit()..fetchStoreProducts(storeId),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            storeName,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeightHelper.bold,
              color: ColorsManager.blackColor,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: ColorsManager.whiteColor,
          actions: [
            IconButton(
              icon: Icon(Icons.info_outline_rounded, color: ColorsManager.mainColor, size: 22.sp),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  NamedRoutesApp.storeDetailsScreen,
                  arguments: {'storeId': storeId},
                );
              },
            ),
          ],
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

              if (state is StoreProductsSuccess) {
                return SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      // Store Header Banner Card
                      Container(
                        padding: EdgeInsets.all(14.w),
                        decoration: BoxDecoration(
                          color: ColorsManager.mainColor.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 50.w,
                              height: 50.w,
                              decoration: BoxDecoration(
                                color: ColorsManager.whiteColor,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.network(
                                  state.store.logoUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Icon(
                                    Icons.storefront_rounded,
                                    color: ColorsManager.mainColor,
                                    size: 28.sp,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.store.name,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeightHelper.bold,
                                      color: ColorsManager.blackColor,
                                    ),
                                  ),
                                  Text(
                                    state.store.location,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: ColorsManager.lightGrayColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  NamedRoutesApp.storeDetailsScreen,
                                  arguments: {'storeId': storeId},
                                );
                              },
                              child: Text(
                                'التفاصيل',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: ColorsManager.mainColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18.h),

                      // Product Grid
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
}
