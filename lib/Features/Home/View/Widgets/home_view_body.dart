import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../Core/Utils/app_router.dart';
import '../../../../Core/Utils/images_manager.dart';
import 'categories_slider_section.dart';
import 'custom_search_bar.dart';
import 'food_card.dart';
import 'home_header.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    HomeHeader(),
                    SizedBox(height: 24),
                    CustomSearchBar(),
                    SizedBox(height: 24),
                    CategoriesSliderSection(),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => GridFoodCard(
                    image: ImagesManager.burgerCardPng,
                    title: 'Burger $index',
                    price: '\$12',
                    rating: 4.5,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRouter.productDetailsView,
                    ),
                  ),
                  childCount: 10,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
