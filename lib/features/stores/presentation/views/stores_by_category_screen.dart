import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_cubit.dart';
import 'package:souqplus_customer_app/features/stores/presentation/cubit/stores_state.dart';
import 'package:souqplus_customer_app/features/stores/presentation/widgets/store_card_widget.dart';

class StoresByCategoryScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const StoresByCategoryScreen({
    required this.categoryId,
    required this.categoryName,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StoresCubit()..fetchStoresByCategory(categoryId),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            categoryName,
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

              if (state is StoresByCategorySuccess) {
                if (state.stores.isEmpty) {
                  return Center(
                    child: Text(
                      'لا توجد متاجر في هذا القسم حالياً',
                      style: TextStyle(fontSize: 14.sp, color: ColorsManager.lightGrayColor),
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: state.stores.length,
                  itemBuilder: (context, index) {
                    return StoreCardWidget(store: state.stores[index]);
                  },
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
