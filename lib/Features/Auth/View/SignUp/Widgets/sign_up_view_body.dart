import 'package:Hungry_App/Features/Auth/View/SignUp/Widgets/sign_up_form.dart';
import 'package:Hungry_App/Features/Auth/View/SignUp/Widgets/sign_up_header.dart';
import 'package:flutter/material.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import '../../SignIn/Widgets/auth_top_clipper.dart';

class SignUpBodyView extends StatefulWidget {
  const SignUpBodyView({super.key});

  @override
  State<SignUpBodyView> createState() => _SignUpBodyViewState();
}

class _SignUpBodyViewState extends State<SignUpBodyView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;
    final headerHeight = size.height * 0.32;

    return Scaffold(
      backgroundColor: ColorsManager.primary,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [ColorsManager.lightGreen, ColorsManager.primary],
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      ClipPath(
                        clipper: AuthTopClipper(),
                        child: Container(
                          height: headerHeight,
                          width: double.infinity,
                          color: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: SignUpHeader(padding: padding),
                        ),
                      ),

                      // Form
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: SignUpForm(formKey: _formKey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
