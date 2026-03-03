import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Utils/colors_manager.dart';
import '../Utils/styles_manager.dart';

class AppButton extends StatelessWidget {
  final String? text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final TextStyle? textStyle;
  final bool isIconButton;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;
  const AppButton({
    super.key,
    this.text,
    required this.onPressed,
    this.backgroundColor,
    this.width,
    this.height,
    this.borderRadius,
    this.textStyle,
    this.isIconButton = false,
    this.icon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 55.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? ColorsManager.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 20.r),
          ),
          elevation: 0,
          padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w),
        ),
        child: isIconButton
            ? Icon(icon, color: Colors.white, size: 20.sp)
            : Text(
                text ?? '',
                style:
                    textStyle ??
                    StylesManager.bodyMedium(font: AppFont.poppins).copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
              ),
      ),
    );
  }
}
