import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(pinned: true, delegate: _HeaderDelegate());
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  final double maxH = 260.h;
  final double minH = 100.h;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final progress = (shrinkOffset / (maxH - minH)).clamp(0.0, 1.0);

    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                ColorsManager.primary,
                ColorsManager.primary.withOpacity(0.9),
                ColorsManager.primary.withOpacity(0.85),
              ],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.r),
              bottomRight: Radius.circular(24.r),
            ),
          ),
        ),

        if (progress > 0.6)
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.1)),
          ),

        ProfileAvatar(progress: progress),
      ],
    );
  }

  @override
  double get maxExtent => maxH;

  @override
  double get minExtent => minH;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
