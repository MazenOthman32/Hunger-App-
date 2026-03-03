import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../Utils/images_manager.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.pop(context),
        splashColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade500,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SvgPicture.asset(ImagesManager.backArrowSvg),
        ),
      ),
    );
  }
}
