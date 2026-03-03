import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import 'Slider Components/custom_spice_slider.dart';

class SpiceSection extends StatelessWidget {
  const SpiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          ImagesManager.sandwichPng,
          height: 220.h,
          width: 120.w, // responsive
          fit: BoxFit.contain,
        ),

        SizedBox(width: 15.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Customize ',
                          style: StylesManager.bodyLarge(font: AppFont.poppins)
                              .copyWith(
                                color: ColorsManager.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        TextSpan(
                          text:
                              'Your Burger to Your Tastes. Ultimate Experience',
                          style: StylesManager.bodySmall(
                            font: AppFont.poppins,
                          ).copyWith(color: ColorsManager.primary),
                        ),
                      ],
                    ),
                    maxLines: 6,
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
              SizedBox(height: 20.h),
              CustomSpiceSlider(),
            ],
          ),
        ),
      ],
    );
  }
}
