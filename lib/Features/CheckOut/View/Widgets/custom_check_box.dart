import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';

class CustomCheckBox extends StatefulWidget {
  final String title;
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const CustomCheckBox({
    Key? key,
    required this.title,
    this.initialValue = false,
    this.onChanged,
  }) : super(key: key);

  @override
  _CustomCheckBoxState createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  late bool isChecked;

  @override
  void initState() {
    super.initState();
    isChecked = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: isChecked,
      onChanged: (value) {
        setState(() {
          isChecked = value ?? false;
        });
        if (widget.onChanged != null) {
          widget.onChanged!(isChecked);
        }
      },
      activeColor: ColorsManager.primary,
      checkColor: Colors.white,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      checkboxShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6.r),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(
        widget.title,
        style: StylesManager.bodySmall(font: AppFont.poppins).copyWith(
          fontSize: 10.5.sp,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
