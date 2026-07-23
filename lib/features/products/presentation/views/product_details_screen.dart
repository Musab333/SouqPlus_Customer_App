import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/core/utils/app_message.dart';
import 'package:souqplus_customer_app/core/widgets/ButtonCustum.dart';
import 'package:souqplus_customer_app/features/products/presentation/cubit/product_details_cubit.dart';
import 'package:souqplus_customer_app/features/products/presentation/cubit/product_details_state.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String productId;

  const ProductDetailsScreen({required this.productId, super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProductDetailsCubit()..fetchProductDetails(widget.productId),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            'تفاصيل المنتج',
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
              icon: Icon(
                Icons.favorite_border_rounded,
                color: ColorsManager.blackColor,
                size: 22.sp,
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: SafeArea(
          child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
            builder: (context, state) {
              if (state is ProductDetailsLoading ||
                  state is ProductDetailsInitial) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: ColorsManager.mainColor,
                  ),
                );
              }

              if (state is ProductDetailsError) {
                return Center(child: Text(state.message));
              }

              if (state is ProductDetailsSuccess) {
                final product = state.product;
                final hasDiscount =
                    product.discountPrice != null &&
                    product.discountPrice! < product.price;

                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Gallery Slider
                            SizedBox(
                              height: 240.h,
                              child: Stack(
                                children: [
                                  PageView.builder(
                                    controller: _pageController,
                                    itemCount: product.galleryImages.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        decoration: BoxDecoration(
                                          color: ColorsManager.surfaceColor,
                                          borderRadius: BorderRadius.circular(
                                            20.r,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20.r,
                                          ),
                                          child: Image.network(
                                            product.galleryImages[index],
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Icon(
                                              Icons.shopping_bag_outlined,
                                              size: 60.sp,
                                              color:
                                                  ColorsManager.lightGrayColor,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  if (product.galleryImages.length > 1)
                                    Positioned(
                                      bottom: 12.h,
                                      left: 0,
                                      right: 0,
                                      child: Center(
                                        child: SmoothPageIndicator(
                                          controller: _pageController,
                                          count: product.galleryImages.length,
                                          effect: ExpandingDotsEffect(
                                            dotHeight: 6.h,
                                            dotWidth: 6.w,
                                            spacing: 6.w,
                                            activeDotColor:
                                                ColorsManager.mainColor,
                                            dotColor: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(height: 18.h),

                            // Store info link
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  NamedRoutesApp.storeProductsScreen,
                                  arguments: {
                                    'storeId': product.storeId,
                                    'storeName': product.storeName,
                                  },
                                );
                              },
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.storefront_rounded,
                                    size: 20.sp,
                                    color: ColorsManager.mainColor,
                                  ),
                                  SizedBox(width: 6.w),
                                  Text(
                                    product.storeName,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeightHelper.bold,
                                      color: ColorsManager.mainColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 14.sp,
                                    color: ColorsManager.lightGrayColor,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 12.h),

                            // Product Name
                            Text(
                              product.name,
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: ColorsManager.blackColor,
                              ),
                            ),
                            SizedBox(height: 10.h),

                            // Price & Stock
                            Row(
                              children: [
                                Text(
                                  '${(hasDiscount ? product.discountPrice : product.price)?.toStringAsFixed(0)} د.س',
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: ColorsManager.blackColor,
                                  ),
                                ),
                                if (hasDiscount) ...[
                                  SizedBox(width: 10.w),
                                  Text(
                                    '${product.price.toStringAsFixed(0)} د.س',
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      color: ColorsManager.lightGrayColor,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ],
                                const Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ColorsManager.successColor
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Text(
                                    'متوفر (${product.availableQuantity ?? 10})',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeightHelper.bold,
                                      color: ColorsManager.successColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            // Quantity Selector
                            Row(
                              children: [
                                Text(
                                  'الكمية:',
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: ColorsManager.blackColor,
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: ColorsManager.dividerColor,
                                    ),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.remove),
                                        onPressed: () {
                                          if (_quantity > 1) {
                                            setState(() => _quantity--);
                                          }
                                        },
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                        ),
                                        child: Text(
                                          '$_quantity',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeightHelper.bold,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.add),
                                        onPressed: () {
                                          if (_quantity <
                                              (product.availableQuantity ??
                                                  99)) {
                                            setState(() => _quantity++);
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            // Description
                            Text(
                              'الوصف',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: ColorsManager.blackColor,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              product.description ?? '',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorsManager.lightGrayColor,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 24.h),
                          ],
                        ),
                      ),
                    ),

                    // Action buttons bar
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: ColorsManager.whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 16,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ButtonCustum(
                              textButton: 'إضافة إلى السلة',
                              backgroundColor: ColorsManager.mainColor
                                  .withOpacity(0.12),
                              textColor: ColorsManager.mainColor,
                              onPressed: () async {
                                final success = await context
                                    .read<ProductDetailsCubit>()
                                    .addToCart(product, _quantity);
                                if (context.mounted) {
                                  if (success) {
                                    // AppMessage.showSuccessDialog(
                                    //   context,
                                    //   message: 'تمت إضافة $quantity من "${product.name}" إلى السلة',
                                    // );
                                  } else {
                                    AppMessage.showErrorDialog(
                                      context,
                                      message: 'فشلت إضافة المنتج إلى السلة',
                                    );
                                  }
                                }
                              },
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ButtonCustum(
                              textButton: 'شراء الآن',
                              onPressed: () async {
                                await context
                                    .read<ProductDetailsCubit>()
                                    .addToCart(product, _quantity);
                                if (context.mounted) {
                                  Navigator.pushNamed(
                                    context,
                                    NamedRoutesApp.cartScreen,
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
