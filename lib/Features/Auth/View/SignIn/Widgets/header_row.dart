import 'package:flutter/material.dart';

import '../../../../../Core/Utils/app_router.dart';
import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/images_manager.dart';
import '../../../../../Core/Utils/styles_manager.dart';

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key, required this.padding});
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final imageHeight = MediaQuery.of(context).size.height * 0.03;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: padding.top + 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(ImagesManager.hungryInGreenPng, height: imageHeight),

          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.signUpView);
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),

                  color: ColorsManager.primary.withOpacity(0.05),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.person_outline,
                      color: ColorsManager.primary,
                      size: imageHeight,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Sign Up",
                      style: StylesManager.bodySmall(
                        font: AppFont.LuckiestGuy,
                      ).copyWith(color: ColorsManager.primary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
