import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/features/stores/domain/entities/store_entity.dart';

class StoreCardWidget extends StatelessWidget {
  final StoreEntity store;

  const StoreCardWidget({required this.store, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          NamedRoutesApp.storeProductsScreen,
          arguments: {
            'storeId': store.id,
            'storeName': store.name,
          },
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: ColorsManager.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: ColorsManager.surfaceColor),
        ),
        child: Row(
          children: [
            // Store logo
            Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                color: ColorsManager.surfaceColor,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: Image.network(
                  store.logoUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.storefront_rounded,
                    size: 30.sp,
                    color: ColorsManager.mainColor,
                  ),
                ),
              ),
            ),
            SizedBox(width: 14.w),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.name,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: ColorsManager.blackColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 14.sp, color: ColorsManager.lightGrayColor),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          store.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorsManager.lightGrayColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.star_rounded, size: 16.sp, color: ColorsManager.ratingColor),
                      SizedBox(width: 4.w),
                      Text(
                        store.rating.toString(),
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: ColorsManager.blackColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.sp,
              color: ColorsManager.lightGrayColor,
            ),
          ],
        ),
      ),
    );
  }
}
