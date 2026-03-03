import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/styles_manager.dart';
import 'active_gradient_track_shape.dart';
import 'custom_thumb.dart';

class CustomSpiceSlider extends StatefulWidget {
  const CustomSpiceSlider({super.key});

  @override
  State<CustomSpiceSlider> createState() => _CustomSpiceSliderState();
}

class _CustomSpiceSliderState extends State<CustomSpiceSlider> {
  double spice = 0;

  Color getDynamicColor(double value) {
    if (value <= 1) return ColorsManager.primary;
    if (value <= 3) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    final dynamicColor = getDynamicColor(spice);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w), // Padding responsive
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Spice Level 🌶️ ${spice.round()}",
            style: StylesManager.caption(
              font: AppFont.LuckiestGuy,
            ).copyWith(color: dynamicColor, fontSize: 14.sp),
          ),
          SizedBox(height: 12.h),

          // Slider responsive
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 10.h,
              trackShape: ActiveGradientTrackShape(dynamicColor),
              thumbShape: CustomThumb(baseRadius: 10.r, color: dynamicColor),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
              overlayColor: dynamicColor.withOpacity(0.15),
            ),
            child: Slider(
              min: 0,
              max: 5,
              divisions: 5,
              value: spice,
              onChanged: (value) {
                HapticFeedback.lightImpact();
                setState(() {
                  spice = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
