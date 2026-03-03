import 'package:flutter/material.dart';

class ActiveGradientTrackShape extends SliderTrackShape {
  final Color activeColor;

  ActiveGradientTrackShape(this.activeColor);

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 8;
    final double trackLeft = offset.dx + 24;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - 48;

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    required TextDirection textDirection,
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final Canvas canvas = context.canvas;

    /// Active Part
    final activeRect = Rect.fromLTRB(
      trackRect.left,
      trackRect.top,
      thumbCenter.dx,
      trackRect.bottom,
    );

    final activePaint = Paint()
      ..shader = LinearGradient(
        colors: [activeColor.withOpacity(0.7), activeColor],
      ).createShader(activeRect);

    canvas.drawRRect(
      RRect.fromRectAndRadius(activeRect, const Radius.circular(20)),
      activePaint,
    );

    /// Inactive Part
    final inactiveRect = Rect.fromLTRB(
      thumbCenter.dx,
      trackRect.top,
      trackRect.right,
      trackRect.bottom,
    );

    final inactivePaint = Paint()..color = Colors.grey.shade300;

    canvas.drawRRect(
      RRect.fromRectAndRadius(inactiveRect, const Radius.circular(20)),
      inactivePaint,
    );
  }
}
