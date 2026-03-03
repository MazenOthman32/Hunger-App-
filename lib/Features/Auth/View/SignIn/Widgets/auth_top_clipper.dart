import 'package:flutter/material.dart';

class AuthTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height * 0.82);
    path.cubicTo(
      size.width * 0.05,
      size.height * 0.75,
      size.width * 0.18,
      size.height * 0.88,
      size.width * 0.40,
      size.height * 0.88,
    );
    path.cubicTo(
      size.width * 0.62,
      size.height * 0.88,
      size.width * 0.72,
      size.height * 0.75,
      size.width * 0.78,
      size.height * 0.70,
    );
    path.cubicTo(
      size.width * 0.88,
      size.height * 0.62,
      size.width * 0.94,
      size.height * 0.50,
      size.width,
      size.height * 0.42,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
