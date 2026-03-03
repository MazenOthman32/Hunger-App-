import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import '../../../../Core/Widgets/app_button.dart';

class CustomPaymentDialog extends StatelessWidget {
  final String title;
  final String message;
  final String imagePath;
  final String buttonText;
  final VoidCallback? onButtonPressed;

  const CustomPaymentDialog({
    super.key,
    this.title = 'Successful',
    required this.message,
    required this.imagePath,
    this.buttonText = 'OK',
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: ColorsManager.primary,
              radius: 50.r,
              child: Image.asset(imagePath, width: 55.w, height: 55.h),
            ),
            SizedBox(height: 20.h),

            Text(
              title,
              style: StylesManager.bodyMedium(
                font: AppFont.LuckiestGuy,
              ).copyWith(fontSize: 26.sp, color: ColorsManager.primary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),

            Text(
              message,
              style: StylesManager.bodySmall(
                font: AppFont.poppins,
              ).copyWith(fontSize: 14.sp, color: Colors.grey.shade700),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),

            SizedBox(
              width: double.infinity,
              child: AppButton(
                borderRadius: 12.r,
                text: buttonText,
                onPressed: onButtonPressed ?? () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
