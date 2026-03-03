import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(18),
      child: TextField(
        cursorWidth: 3,
        cursorColor: ColorsManager.primary,
        style: StylesManager.bodySmall(
          font: AppFont.poppins,
        ).copyWith(color: Colors.black),
        decoration: InputDecoration(
          hintText: 'SEARCH ...',
          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 20,
          ),

          prefixIcon: Icon(
            CupertinoIcons.search,
            color: Colors.grey[600],
            size: 28,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          hintStyle: StylesManager.bodySmall(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: Colors.grey[600]),
        ),
      ),
    );
  }
}
