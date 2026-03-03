import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import '../../../../../Core/Utils/images_manager.dart';
import '../../../../../Core/Widgets/app_button.dart';
import '../../../../CheckOut/View/Widgets/payment_method_tile.dart';
import '../../Profile Home/Widgets/profile_header.dart';
import 'profile_text_field.dart';

class EditProfileViewBody extends StatefulWidget {
  const EditProfileViewBody({super.key});

  @override
  State<EditProfileViewBody> createState() => _EditProfileViewBodyState();
}

class _EditProfileViewBodyState extends State<EditProfileViewBody> {
  File? _image;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _deliveryAddressController = TextEditingController();

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _deliveryAddressController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final name = _nameController.text;
    final email = _emailController.text;
    final phone = _phoneController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated Successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            ProfileHeader(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Column(
                  children: [
                    ProfileTextField(
                      controller: _nameController,
                      label: "Full Name",
                      hint: "Enter your full name",
                    ),
                    ProfileTextField(
                      controller: _emailController,
                      label: "Email",
                      keyboardType: TextInputType.emailAddress,
                      hint: 'Example@gmail.com',
                    ),
                    ProfileTextField(
                      controller: _phoneController,
                      label: "Phone Number",
                      keyboardType: TextInputType.phone,
                      hint: '+20 123456789',
                    ),
                    ProfileTextField(
                      controller: _deliveryAddressController,
                      label: "Delivery address",
                      keyboardType: TextInputType.text,
                      hint: 'Sleem st, Caio, Egypt',
                    ),
                    PaymentMethodTile(
                      gradient: LinearGradient(
                        colors: [
                          ColorsManager.primary,
                          ColorsManager.primary.withOpacity(0.7),
                          ColorsManager.primary.withOpacity(0.4),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      title: 'Credit Card',
                      value: 'credit_card',
                      groupValue: 'selectedPayment',
                      iconPath: ImagesManager.visaPng,
                      onChanged: (value) {},
                    ),

                    SizedBox(height: 20.h),
                    AppButton(
                      text: "Save Changes",
                      onPressed: _saveProfile,
                      borderRadius: 12.r,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
