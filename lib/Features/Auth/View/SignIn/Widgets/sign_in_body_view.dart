import 'package:Hungry_App/Features/Auth/View/SignIn/Widgets/title_partition.dart';
import 'package:flutter/material.dart';

import '../../../../../Core/Utils/colors_manager.dart';
import 'auth_top_clipper.dart';
import 'header_row.dart';
import 'sign_in_form.dart';

class SignInBodyView extends StatefulWidget {
  const SignInBodyView({super.key});

  @override
  State<SignInBodyView> createState() => _SignInBodyViewState();
}

class _SignInBodyViewState extends State<SignInBodyView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;
    final headerHeight = size.height * 0.42;

    return Scaffold(
      backgroundColor: ColorsManager.primary,
      resizeToAvoidBottomInset: true,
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
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ClipPath(
                          clipper: AuthTopClipper(),
                          child: Container(
                            height: headerHeight,
                            width: double.infinity,
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HeaderRow(padding: padding),
                                const SizedBox(height: 16),
                                const TitlePartition(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: SignInForm(formKey: _formKey),
                    ),

                    const SizedBox(height: 40),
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
