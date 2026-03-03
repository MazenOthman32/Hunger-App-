import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/Utils/colors_manager.dart';
import '../../../../Core/Utils/images_manager.dart';
import '../../../../Core/Utils/styles_manager.dart';
import 'custom_check_box.dart';
import 'payment_method_tile.dart';

class PaymentSection extends StatefulWidget {
  const PaymentSection({super.key});

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}

class _PaymentSectionState extends State<PaymentSection> {
  String selectedPayment = 'cash';
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment methods',
          style: StylesManager.bodyMedium(font: AppFont.LuckiestGuy),
        ),
        SizedBox(height: 20.h),
        PaymentMethodTile(
          gradient: LinearGradient(
            colors: [
              ColorsManager.primary.withOpacity(0.85),
              ColorsManager.primary.withOpacity(0.65),
              ColorsManager.primary.withOpacity(0.45),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          title: 'Cash',
          value: 'cash',
          groupValue: selectedPayment,
          iconPath: ImagesManager.cashPng,
          onChanged: (value) {
            setState(() {
              selectedPayment = value;
            });
          },
        ),
        PaymentMethodTile(
          gradient: LinearGradient(
            colors: [
              ColorsManager.brown,
              Colors.brown.shade700,
              Colors.brown.shade400,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          title: 'Credit Card',
          value: 'credit_card',
          groupValue: selectedPayment,
          iconPath: ImagesManager.visaPng,
          onChanged: (value) {
            setState(() {
              selectedPayment = value;
            });
          },
        ),
        const CustomCheckBox(title: 'Save card details for future payments'),
      ],
    );
  }
}
