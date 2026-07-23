import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/routing/routes_app.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/core/themes/font_weight_helper.dart';
import 'package:souqplus_customer_app/features/home/domain/entities/category_entity.dart';

class CategoryPreviewWidget extends StatelessWidget {
  final List<CategoryEntity> categories;

  const CategoryPreviewWidget({required this.categories, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الأقسام',
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeightHelper.bold,
                color: ColorsManager.blackColor,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, NamedRoutesApp.categoriesScreen);
              },
              child: Text(
                'عرض الكل',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeightHelper.semiBold,
                  color: ColorsManager.mainColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 85.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              final cat = categories[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    NamedRoutesApp.storesByCategoryScreen,
                    arguments: {
                      'categoryId': cat.id,
                      'categoryName': cat.name,
                    },
                  );
                },
                child: Column(
                  children: [
                    Container(
                      width: 56.w,
                      height: 56.w,
                      decoration: BoxDecoration(
                        color: ColorsManager.mainColor.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getCategoryIcon(cat.iconUrl),
                        color: ColorsManager.mainColor,
                        size: 26.sp,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      cat.name,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeightHelper.medium,
                        color: ColorsManager.blackColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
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
