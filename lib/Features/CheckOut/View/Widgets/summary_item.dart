import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/styles_manager.dart';

class SummaryItem extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final TextStyle? valueStyle;
  final String value;
  const SummaryItem({
    Key? key,
    this.titleStyle,
    this.valueStyle,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        children: [
          Text(
            title,
            style:
                titleStyle ??
                StylesManager.bodyMedium().copyWith(color: Colors.grey[600]),
          ),
          const Spacer(),
          Text(
            value,
            style:
                valueStyle ??
                StylesManager.bodyMedium(
                  font: AppFont.poppins,
                ).copyWith(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
