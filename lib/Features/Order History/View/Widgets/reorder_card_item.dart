import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import '../../../../Core/Widgets/app_button.dart';

class ReorderCardItem extends StatelessWidget {
  const ReorderCardItem({
    super.key,
    required this.quantity,
    required this.price,
  });
  final int quantity;
  final double price;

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
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    ImagesManager.burgerCardPng,
                    height: 100.h,
                    width: 100.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Hamburger',
                        style: StylesManager.bodySmall(
                          font: AppFont.LuckiestGuy,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text('Qty: X$quantity', style: StylesManager.bodySmall()),
                      SizedBox(height: 6.h),
                      Text('Price $price', style: StylesManager.bodySmall()),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              AppButton(
                text: 'Re Order',
                height: 42.h,

                borderRadius: 14.r,
                textStyle: StylesManager.bodySmall(
                  font: AppFont.LuckiestGuy,
                ).copyWith(color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
