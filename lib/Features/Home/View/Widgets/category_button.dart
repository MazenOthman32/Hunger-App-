import 'package:flutter/material.dart';

import '../../../../Core/Utils/styles_manager.dart';

class CategoryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color textColor;
  const CategoryButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.backgroundColor,
    this.textStyle,
    this.padding = const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
    this.borderRadius = 18,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: Text(
              text,
              style:
                  textStyle ??
                  StylesManager.bodyMedium(
                    font: AppFont.LuckiestGuy,
                  ).copyWith(color: textColor),
            ),
          ),
        ),
      ),
    );
  }
}
