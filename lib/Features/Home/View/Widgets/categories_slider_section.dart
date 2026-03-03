import 'package:flutter/material.dart';

import '../../../../Core/Utils/colors_manager.dart';
import 'category_button.dart';

class CategoriesSliderSection extends StatefulWidget {
  const CategoriesSliderSection({super.key});

  @override
  State<CategoriesSliderSection> createState() =>
      _CategoriesSliderSectionState();
}

class _CategoriesSliderSectionState extends State<CategoriesSliderSection> {
  @override
  late List<String> categories;
  int selectedCategoryIndex = 0;
  @override
  void initState() {
    categories = ['All', 'Combos', 'Sliders', 'Classic'];
    super.initState();
  }

  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(categories.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(right: 4.0),
            child: CategoryButton(
              text: categories[index],
              onTap: () {
                setState(() {
                  selectedCategoryIndex = index;
                });
              },
              backgroundColor: selectedCategoryIndex == index
                  ? ColorsManager.primary
                  : Colors.white10,
              textColor: selectedCategoryIndex == index
                  ? Colors.white
                  : Colors.black45,
            ),
          );
        }),
      ),
    );
  }
}
