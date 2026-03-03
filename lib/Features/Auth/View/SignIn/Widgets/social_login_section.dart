import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../Core/Utils/app_router.dart';
import '../../../../../Core/Utils/styles_manager.dart';
import 'custom_icon_button.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "or Sign In with",

          style: StylesManager.caption(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: Colors.white.withOpacity(.6)),
        ),
        const SizedBox(height: 16),
        CustomIconButton(
          color: Colors.teal.shade800,
          icon: FontAwesomeIcons.google,
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRouter.rootView);
          },
        ),
      ],
    );
  }
}
