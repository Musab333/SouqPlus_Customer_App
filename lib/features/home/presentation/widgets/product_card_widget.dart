import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/product_entity.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback? onAddToCart;

  const ProductCardWidget({
    required this.product,
    this.onAddToCart,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final hasDiscount = product.discountPrice != null && product.discountPrice! < product.price;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          NamedRoutesApp.productDetailsScreen,
          arguments: {'productId': product.id},
        );
      },
      child: Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image + Badge + Favorite Icon
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorsManager.surfaceColor,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Center(
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 40.sp,
                            color: ColorsManager.lightGrayColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (hasDiscount)
                    Positioned(
                      top: 8.h,
                      right: 8.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: ColorsManager.discountColor,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          'خصم',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                            fontWeight: FontWeightHelper.bold,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: const BoxDecoration(
                        color: ColorsManager.whiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.favorite_border_rounded,
                        size: 16.sp,
                        color: ColorsManager.lightGrayColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Details
            Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.storeName,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: ColorsManager.mainColor,
                      fontWeight: FontWeightHelper.semiBold,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: ColorsManager.blackColor,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${(hasDiscount ? product.discountPrice : product.price)?.toStringAsFixed(0)} د.س',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: ColorsManager.blackColor,
                            ),
                          ),
                          if (hasDiscount)
                            Text(
                              '${product.price.toStringAsFixed(0)} د.س',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorsManager.lightGrayColor,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                      InkWell(
                        onTap: onAddToCart,
                        borderRadius: BorderRadius.circular(10.r),
                        child: Container(
                          padding: EdgeInsets.all(7.w),
                          decoration: BoxDecoration(
                            color: ColorsManager.mainColor,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.add_shopping_cart_rounded,
                            color: ColorsManager.whiteColor,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
