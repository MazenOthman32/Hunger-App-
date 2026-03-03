import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomIconButton extends StatefulWidget {
  const CustomIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 52,
    this.color = Colors.transparent,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final double size;
  final Color color;

  @override
  State<CustomIconButton> createState() => _CustomIconButtonState();
}

class _CustomIconButtonState extends State<CustomIconButton> {
  bool _isPressed = false;

  void _handleTap() {
    HapticFeedback.lightImpact(); //
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        splashColor: Colors.white24,
        highlightColor: Colors.transparent,
        onHighlightChanged: (value) {
          setState(() => _isPressed = value);
        },
        onTap: _handleTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.88 : 1,
          duration: const Duration(milliseconds: 120),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: widget.size,
            width: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: widget.color.withOpacity(_isPressed ? 0.9 : 0.7),

              boxShadow: _isPressed
                  ? []
                  : [
                      BoxShadow(
                        color: widget.color.withOpacity(0.6),
                        blurRadius: 12,
                        spreadRadius: 1,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
            ),
            child: Center(
              child: AnimatedRotation(
                turns: _isPressed ? 0.05 : 0,
                duration: const Duration(milliseconds: 120),
                child: Icon(
                  widget.icon,
                  color: Colors.white,
                  size: widget.size * 0.45,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
