import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../Core/Utils/app_router.dart';
import '../../../../../Core/Utils/validations_manager.dart';
import '../../../../../Core/Widgets/custom_button.dart';
import '../../../../../Core/Widgets/custom_text_form_field.dart';
import 'social_login_section.dart';

class SignInForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  SignInForm({super.key, required this.formKey});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          CustomTextFormField(
            controller: emailController,
            validator: ValidationsManager.emailValidator,
            label: 'Email',
            helperText: 'Email must be valid',
            isPassword: false,
          ),
          const SizedBox(height: 16),
          CustomTextFormField(
            controller: passwordController,
            validator: ValidationsManager.passwordValidator,
            label: 'Password',
            helperText: 'Password must be at least 6 characters',
            isPassword: true,
          ),
          const SizedBox(height: 32),
          CustomGradientButton(
            text: "Sign In",
            icon: FontAwesomeIcons.rightToBracket,
            onPressed: () {
              if (widget.formKey.currentState!.validate()) {
                Navigator.pushReplacementNamed(context, AppRouter.rootView);
              }
            },
          ),
          const SizedBox(height: 20),
          const SocialLoginSection(),
        ],
      ),
    );
  }
}
