import 'package:flutter/material.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/styles_manager.dart';

class SignUpHeader extends StatelessWidget {
  final EdgeInsets padding;
  const SignUpHeader({super.key, required this.padding});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: padding.top),
          child: IconButton(
            color: ColorsManager.primary,

            icon: const Icon(Icons.arrow_back_ios_rounded),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        Text(
          "Join Us",
          style: StylesManager.h1(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: ColorsManager.primary),
        ),
        const SizedBox(height: 4),
        Text(
          "Create your account",
          style: StylesManager.bodySmall(font: AppFont.poppins).copyWith(
            color: Colors.black.withOpacity(.7),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
