import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/widgets/TextFieldCustum.dart';

class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const SearchBarWidget({this.onChanged, super.key});

  @override
  Widget build(BuildContext context) {
    return TextFieldCustum(
      hintText: 'ابحث عن منتج، متجر، أو فئة...',
      onChanged: onChanged,
      prefixIcon: Icon(
        Icons.search_rounded,
        size: 22.sp,
        color: Colors.grey.shade500,
      ),
      suffixIcon: Icon(
        Icons.tune_rounded,
        size: 20.sp,
        color: Colors.grey.shade500,
      ),
    );
  }
}
