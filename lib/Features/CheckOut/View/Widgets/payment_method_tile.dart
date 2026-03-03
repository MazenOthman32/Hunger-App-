import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/styles_manager.dart';

class PaymentMethodTile extends StatefulWidget {
  final String title;
  final String value;
  final String groupValue;
  final String iconPath;
  final Gradient? gradient;
  final ValueChanged<String> onChanged;

  const PaymentMethodTile({
    Key? key,
    required this.title,
    required this.value,
    required this.groupValue,
    required this.iconPath,
    required this.onChanged,
    this.gradient,
  }) : super(key: key);

  @override
  State<PaymentMethodTile> createState() => _PaymentMethodTileState();
}

class _PaymentMethodTileState extends State<PaymentMethodTile> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isSelected = widget.value == widget.groupValue;
    final theme = Theme.of(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onChanged(widget.value);
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          transform: _isPressed
              ? (Matrix4.identity()..scale(0.97))
              : Matrix4.identity(),
          margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8.r,
                offset: Offset(0, 4.h),
              ),
            ],
            border: Border.all(
              color: isSelected
                  ? Colors.white24.withOpacity(.35)
                  : Colors.transparent,
              width: 3.r,
              style: BorderStyle.solid,
            ),
          ),
          child: Row(
            children: [
              Image.asset(
                widget.iconPath,
                width: 40.w,
                height: 40.h,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 150),
                  style: StylesManager.bodyMedium(font: AppFont.poppins)
                      .copyWith(
                        color: isSelected ? Colors.white : Colors.white70,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                  child: Text(widget.title),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isSelected
                    ? Icon(
                        CupertinoIcons.checkmark_alt_circle_fill,
                        key: ValueKey(widget.value),
                        color: Colors.white,
                        size: 28.sp,
                      )
                    : Icon(
                        CupertinoIcons.circle,
                        key: ValueKey(widget.value),
                        color: Colors.white,
                        size: 28.sp,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
