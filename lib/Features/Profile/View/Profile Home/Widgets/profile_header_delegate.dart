import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/styles_manager.dart';

class _ProfileHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double maxExtent;
  final double minExtent;
  final String avatar;
  final String name;

  _ProfileHeaderDelegate({
    required this.maxExtent,
    required this.minExtent,
    required this.avatar,
    required this.name,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    final avatarMaxSize = 100.0.r;
    final avatarMinSize = 42.0.r;

    final avatarSize =
        avatarMaxSize - (avatarMaxSize - avatarMinSize) * progress;

    final screenWidth = MediaQuery.of(context).size.width;

    final startLeft = (screenWidth / 2) - avatarMaxSize / 2;
    final endLeft = 20.0.r;

    final avatarLeft = startLeft - (startLeft - endLeft) * progress;

    final avatarTop = 120.r - (100.r * progress);

    final nameSlide = 30.r * (1 - progress);

    return Stack(
      fit: StackFit.expand,
      children: [
        Transform.translate(
          offset: Offset(0, -shrinkOffset * 0.4),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ColorsManager.primary,
                  ColorsManager.primary.withOpacity(0.75),
                ],
              ),
            ),
          ),
        ),

        if (progress > 0.6)
          Container(color: Colors.black.withOpacity(progress * 0.15)),

        Positioned(
          top: avatarTop,
          left: avatarLeft,
          child: Transform.scale(
            scale: 1 - (progress * 0.1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2 * (1 - progress)),
                    blurRadius: 5,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: avatarSize / 2,
                backgroundImage: AssetImage(avatar),
              ),
            ),
          ),
        ),

        Positioned(
          top: avatarTop + 8.r,
          left: avatarLeft + avatarSize + 12.r,
          child: Opacity(
            opacity: progress,
            child: Transform.translate(
              offset: Offset(nameSlide, 0),
              child: Text(
                name,
                style: StylesManager.bodyMedium(
                  font: AppFont.LuckiestGuy,
                ).copyWith(fontSize: 16.sp, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
