import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/images_manager.dart';
import 'toping_card.dart';

class TopingsSection extends StatelessWidget {
  const TopingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 24.w),

        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: 10,
        itemBuilder: (context, index) => const TopingItem(
          title: 'Tomato',
          imagePath: ImagesManager.tomatoPng,
        ),
        separatorBuilder: (context, index) => SizedBox(width: 4.w),
      ),
    );
  }
}
