import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(ImagesManager.hungryInGreenPng, width: 200.w),
            const SizedBox(height: 12),
            Row(
              children: [
                const SizedBox(width: 2),
                Text(
                  'Hello, Welcome Mazen!',
                  style: StylesManager.caption(
                    font: AppFont.LuckiestGuy,
                  ).copyWith(color: Colors.black45),
                ),
              ],
            ),
          ],
        ),
        const CircleAvatar(
          radius: 34,
          backgroundColor: ColorsManager.primary,
          child: CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(ImagesManager.avatarPng),
          ),
        ),
      ],
    );
  }
}
