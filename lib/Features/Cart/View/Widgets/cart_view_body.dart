import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/app_router.dart';
import '../../../Product Details/View/Widgets/custom_bottom_sheet.dart';
import 'card_item.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return const CardItem();
          },
          physics: const BouncingScrollPhysics(),
          itemCount: 10,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        ),
      ),
      bottomNavigationBar: CustomBottomSheet(
        buttonText: 'Check Out',
        price: 99.9,
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.checkOutView);
        },
      ),
    );
  }
}
