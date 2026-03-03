import 'package:flutter/material.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/styles_manager.dart';

class TitlePartition extends StatelessWidget {
  const TitlePartition({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Welcome Back",
          style: StylesManager.h1(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: ColorsManager.primary, fontWeight: FontWeight.w300),
        ),

        const SizedBox(height: 8),

        // Subtitle
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            "Let’s get you something delicious",
            style: StylesManager.bodySmall(font: AppFont.poppins).copyWith(
              color: Colors.black.withOpacity(.75),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
