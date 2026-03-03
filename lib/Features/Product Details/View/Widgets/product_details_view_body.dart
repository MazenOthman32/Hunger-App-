import 'package:Hungry_App/Features/Product%20Details/View/Widgets/spice_section.dart';
import 'package:Hungry_App/Features/Product%20Details/View/Widgets/title_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Core/Widgets/custom_back_button.dart';
import 'custom_bottom_sheet.dart';
import 'topings_section.dart';

class ProductDetailsViewBody extends StatelessWidget {
  const ProductDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          clipBehavior: Clip.none,
          slivers: [
            SliverAppBar(
              elevation: 0,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              leadingWidth: 75.w,
              leading: Padding(
                padding: EdgeInsets.only(left: 24.w, top: 12.h),
                child: const CustomBackButton(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                child: const SpiceSection(),
              ),
            ),

            SliverToBoxAdapter(
              child: TitleSection(title: "Add Extra Toppings"),
            ),
            SliverToBoxAdapter(child: const TopingsSection()),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),

            SliverToBoxAdapter(child: TitleSection(title: "Side Options")),
            SliverToBoxAdapter(child: const TopingsSection()),

            SliverPadding(padding: EdgeInsets.only(bottom: 30.h)),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomSheet(
        buttonText: 'Add To Cart',
        price: 18.19,
        onPressed: () {},
      ),
    );
  }
}
