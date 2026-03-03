import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import 'summary_item.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Summary',
          style: StylesManager.bodyMedium(font: AppFont.LuckiestGuy),
        ),
        SizedBox(height: 20.h),
        SummaryItem(title: 'Order', value: '\$16.48'),
        SizedBox(height: 12.h),
        SummaryItem(title: 'Taxes', value: '\$0.3'),
        SizedBox(height: 12.h),
        SummaryItem(title: 'Delivery Fee', value: '\$1.5'),
        SizedBox(height: 12.h),
        Divider(color: Colors.grey[400], thickness: 3.h),
        SizedBox(height: 12.h),
        SummaryItem(
          title: 'Total:',
          value: '\$18.19',
          valueStyle: StylesManager.bodyLarge(
            font: AppFont.poppins,
          ).copyWith(color: ColorsManager.primary, fontWeight: FontWeight.bold),
          titleStyle: StylesManager.bodyLarge(
            font: AppFont.poppins,
          ).copyWith(color: ColorsManager.primary, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12.h),
        SummaryItem(
          title: 'Estimated delivery time:',
          value: '15 - 30 mins',
          valueStyle: StylesManager.bodySmall(
            font: AppFont.poppins,
          ).copyWith(color: Colors.grey[600], fontSize: 12.sp),
          titleStyle: StylesManager.bodySmall(
            font: AppFont.poppins,
          ).copyWith(color: Colors.grey[600], fontSize: 12.sp),
        ),
      ],
    );
  }
}
