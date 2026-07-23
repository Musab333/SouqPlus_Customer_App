import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:souqplus_customer_app/features/categories/presentation/cubit/categories_state.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoriesCubit()..fetchCategories(),
      child: Scaffold(
        backgroundColor: ColorsManager.whiteColor,
        appBar: AppBar(
          title: Text(
            'جميع الأقسام',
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
          child: BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              if (state is CategoriesLoading || state is CategoriesInitial) {
                return const Center(
                  child: CircularProgressIndicator(color: ColorsManager.mainColor),
                );
              }

              if (state is CategoriesError) {
                return Center(
                  child: Text(state.message),
                );
              }

              if (state is CategoriesSuccess) {
                return GridView.builder(
                  padding: EdgeInsets.all(16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 14.w,
                    mainAxisSpacing: 14.h,
                  ),
                  itemCount: state.categories.length,
                  itemBuilder: (context, index) {
                    final category = state.categories[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          NamedRoutesApp.storesByCategoryScreen,
                          arguments: {
                            'categoryId': category.id,
                            'categoryName': category.name,
                          },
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 60.w,
                              height: 60.w,
                              decoration: BoxDecoration(
                                color: ColorsManager.mainColor.withOpacity(0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _getCategoryIcon(category.iconUrl),
                                color: ColorsManager.mainColor,
                                size: 30.sp,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              category.name,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: ColorsManager.blackColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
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

  IconData _getCategoryIcon(String iconName) {
    switch (iconName) {
      case 'clothing':
        return Icons.checkroom_rounded;
      case 'perfume':
        return Icons.auto_awesome_rounded;
      case 'watch':
        return Icons.watch_rounded;
      case 'jewelry':
        return Icons.diamond_rounded;
      case 'electronics':
        return Icons.devices_rounded;
      case 'shoes':
        return Icons.roller_skating_rounded;
      case 'bags':
        return Icons.shopping_bag_rounded;
      default:
        return Icons.category_rounded;
    }
  }
}
