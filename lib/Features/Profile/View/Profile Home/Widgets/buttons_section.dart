import 'package:flutter/material.dart';

import '../../../../../Core/Utils/app_router.dart';
import 'profile_button.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key});
  final buttons = const [
    {
      "icon": Icons.favorite,
      "title": "Favorites",
      "color": Colors.redAccent,
      "route": AppRouter.favoritesView,
    },
    {
      "icon": Icons.person,
      "title": "Edit Profile",
      "color": Colors.blueAccent,
      "route": AppRouter.editProfileView,
    },
    {
      "icon": Icons.lock,
      "title": "Change Password",
      "color": Colors.orangeAccent,
    },
    {"icon": Icons.settings, "title": "Settings", "color": Colors.grey},
    {
      "icon": Icons.help_outline,
      "title": "Help & Support",
      "color": Colors.blueAccent,
    },
    {"icon": Icons.logout, "title": "Logout", "color": Colors.redAccent},
  ];
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final btn = buttons[index];
            return AnimatedProfileButton(
              onTap: () {
                Navigator.pushNamed(context, btn["route"] as String);
              },
              icon: btn["icon"] as IconData,
              title: btn["title"] as String,
              color: btn["color"] as Color,

              delay: index * 0.1,
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemCount: buttons.length,
        ),
      ),
    );
  }
}
