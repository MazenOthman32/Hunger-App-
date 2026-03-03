import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../Core/Utils/app_router.dart';
import '../../../../../Core/Utils/validations_manager.dart';
import '../../../../../Core/Widgets/custom_button.dart';
import '../../../../../Core/Widgets/custom_text_form_field.dart';

class SignUpForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  SignUpForm({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextFormField(
            controller: fullNameController,
            label: 'Full Name',
            keyboardType: TextInputType.name,
            validator: ValidationsManager.fullNameValidator,
          ),
          const SizedBox(height: 16),

          CustomTextFormField(
            controller: emailController,
            label: 'Email Address',
            keyboardType: TextInputType.emailAddress,
            validator: ValidationsManager.emailValidator,
          ),
          const SizedBox(height: 16),

          CustomTextFormField(
            controller: phoneController,
            label: 'Phone Number',
            keyboardType: TextInputType.phone,
            validator: ValidationsManager.phoneValidator,
          ),
          const SizedBox(height: 16),

          CustomTextFormField(
            controller: passwordController,
            label: 'Password',
            isPassword: true,
            validator: ValidationsManager.passwordValidator,
          ),
          const SizedBox(height: 16),

          CustomTextFormField(
            controller: confirmController,
            label: 'Confirm Password',
            isPassword: true,
            validator: (value) => ValidationsManager.confirmPasswordValidator(
              value,
              passwordController.text,
            ),
          ),
          const SizedBox(height: 32),

          CustomGradientButton(
            text: "Create Account",
            icon: FontAwesomeIcons.userPlus,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pushReplacementNamed(context, AppRouter.rootView);
              }
            },
          ),
        ],
      ),
    );
  }
}
