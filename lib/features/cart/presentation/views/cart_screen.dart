import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/core/widgets/ButtonCustum.dart';
import 'package:souqplus_customer_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:souqplus_customer_app/features/cart/presentation/cubit/cart_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit()..fetchCartItems(),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            'سلة التسوق',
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
          child: BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state is CartLoading || state is CartInitial) {
                return const Center(
                  child: CircularProgressIndicator(color: ColorsManager.mainColor),
                );
              }

              if (state is CartError) {
                return Center(child: Text(state.message));
              }

              if (state is CartLoaded) {
                if (state.items.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.remove_shopping_cart_rounded,
                          size: 70.sp,
                          color: ColorsManager.lightGrayColor,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'السلة فارغة حالياً',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: ColorsManager.blackColor,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'تصفح المنتجات وأضف ما يعجبك إلى السلة',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorsManager.lightGrayColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.all(16.w),
                        itemCount: state.items.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: ColorsManager.whiteColor,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: ColorsManager.surfaceColor),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Item image
                                Container(
                                  width: 70.w,
                                  height: 70.w,
                                  decoration: BoxDecoration(
                                    color: ColorsManager.surfaceColor,
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: Image.network(
                                      item.productImage,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Icon(
                                        Icons.shopping_bag_outlined,
                                        size: 30.sp,
                                        color: ColorsManager.lightGrayColor,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.w),

                                // Title & Price
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.productName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeightHelper.bold,
                                          color: ColorsManager.blackColor,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        item.storeName,
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: ColorsManager.mainColor,
                                        ),
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        '${item.effectivePrice.toStringAsFixed(0)} د.س',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeightHelper.bold,
                                          color: ColorsManager.blackColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Quantity Controls & Delete
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        color: ColorsManager.errorColor,
                                        size: 20.sp,
                                      ),
                                      onPressed: () {
                                        context.read<CartCubit>().removeItem(item.id);
                                      },
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: ColorsManager.dividerColor),
                                        borderRadius: BorderRadius.circular(8.r),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              context.read<CartCubit>().updateQuantity(item.id, item.quantity - 1);
                                            },
                                            child: Padding(
                                              padding: EdgeInsets.all(4.w),
                                              child: const Icon(Icons.remove, size: 16),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                                            child: Text(
                                              '${item.quantity}',
                                              style: TextStyle(
                                                fontSize: 13.sp,
                                                fontWeight: FontWeightHelper.bold,
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              context.read<CartCubit>().updateQuantity(item.id, item.quantity + 1);
                                            },
                                            child: Padding(
                                              padding: EdgeInsets.all(4.w),
                                              child: const Icon(Icons.add, size: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    // Checkout Summary Bar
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
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'الإجمالي المصرفي:',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  color: ColorsManager.lightGrayColor,
                                ),
                              ),
                              Text(
                                '${state.totalPrice.toStringAsFixed(0)} د.س',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: ColorsManager.blackColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 14.h),
                          ButtonCustum(
                            textButton: 'متابعة الشراء (الدفع)',
                            onPressed: () {
                              Navigator.pushNamed(context, NamedRoutesApp.checkoutScreen);
                            },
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
