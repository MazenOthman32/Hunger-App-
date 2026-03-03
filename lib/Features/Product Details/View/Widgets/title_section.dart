import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/styles_manager.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
      child: Text(
        title,
        style: StylesManager.bodyLarge(
          font: AppFont.poppins,
        ).copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
