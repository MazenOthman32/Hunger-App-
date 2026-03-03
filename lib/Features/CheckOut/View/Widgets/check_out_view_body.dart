import 'package:Hungry_App/Features/CheckOut/View/Widgets/payment_section.dart';
import 'package:Hungry_App/Features/CheckOut/View/Widgets/summary_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Widgets/custom_back_button.dart';
import '../../../Product Details/View/Widgets/custom_bottom_sheet.dart';
import 'custom_payment_dialog.dart';

class CheckOutViewBody extends StatelessWidget {
  const CheckOutViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomBackButton(),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SummarySection(),
            SizedBox(height: 20.h),
            PaymentSection(),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomSheet(
        buttonText: 'Pay Now',
        price: 18.19,
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => CustomPaymentDialog(
              message:
                  'Your payment was successful.A receipt for this purchase has been sent to your email.',
              imagePath: ImagesManager.checkMarkPng,
            ),
          );
        },
      ),
    );
  }
}
