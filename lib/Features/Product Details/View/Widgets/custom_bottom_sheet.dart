import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import '../../../../Core/Widgets/app_button.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    required this.buttonText,
    required this.price,
    required this.onPressed,
  });
  final String buttonText;
  final double price;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(35.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total",
                  style: StylesManager.bodySmall(
                    font: AppFont.LuckiestGuy,
                  ).copyWith(color: Colors.grey[600]),
                ),
                SizedBox(height: 4.h),
                Text(
                  "\$$price",
                  style: StylesManager.h1(
                    font: AppFont.poppins,
                  ).copyWith(color: ColorsManager.primary),
                ),
              ],
            ),
            SizedBox(
              width: 195.w,
              height: 65.h,
              child: AppButton(
                text: buttonText,
                width: 180.w,
                onPressed: onPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
