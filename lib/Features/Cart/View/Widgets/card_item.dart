import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import '../../../../Core/Widgets/app_button.dart';

class CardItem extends StatefulWidget {
  const CardItem({super.key});

  @override
  State<CardItem> createState() => _CardItemState();
}

class _CardItemState extends State<CardItem> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320.w,
      height: 195.h,
      child: Card(
        color: Colors.white,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      ImagesManager.burgerCardPng,
                      height: 100.h,
                      width: 100.w,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Hamburger',
                      style: StylesManager.bodyMedium(
                        font: AppFont.LuckiestGuy,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text('Veggie Burger', style: StylesManager.caption()),
                  ],
                ),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      AppButton(
                        width: 42.w,
                        height: 42.h,
                        borderRadius: 14.r,
                        icon: Icons.remove,
                        onPressed: () {
                          setState(() {
                            if (quantity > 1) {
                              quantity--;
                            }
                          });
                        },
                        isIconButton: true,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(width: 14.w),
                      Text(
                        '$quantity',
                        style:
                            StylesManager.bodyLarge(
                              font: AppFont.LuckiestGuy,
                            ).copyWith(
                              color: ColorsManager.primary,
                              fontSize: 20.sp,
                            ),
                      ),
                      SizedBox(width: 14.w),
                      AppButton(
                        width: 42.w,
                        height: 42.h,
                        borderRadius: 14.r,
                        icon: Icons.add,
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        isIconButton: true,
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),

                  SizedBox(height: 18.h),

                  AppButton(
                    text: 'Remove',
                    height: 42.h,
                    width: 125.w,
                    borderRadius: 14.r,
                    textStyle: StylesManager.bodySmall(
                      font: AppFont.LuckiestGuy,
                    ).copyWith(color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
