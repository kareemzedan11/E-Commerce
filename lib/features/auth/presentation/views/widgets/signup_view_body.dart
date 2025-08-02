import 'package:ecommerceapp/core/helper/build_error_bar.dart';
import 'package:ecommerceapp/core/utils/app_text_styles.dart';
import 'package:ecommerceapp/core/utils/assets_manager.dart';
import 'package:ecommerceapp/core/utils/colors_manager.dart';
import 'package:ecommerceapp/core/widgets/custom_botton.dart';
import 'package:ecommerceapp/core/widgets/custom_email_text_form_field.dart';
import 'package:ecommerceapp/core/widgets/custom_text_form_field.dart';
import 'package:ecommerceapp/core/widgets/text_action_prompt.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/custom_signup_form_body.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/or_divider.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/social_login_button.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/social_login_options.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/terms_and_conditions.dart';
import 'package:flutter/material.dart';

class SignupViewBody extends StatefulWidget {
  SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  String? name, email, password;
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 18.0,
                horizontal: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sign Up Account",
                    style: TextStyles.bold28.copyWith(
                      color: const Color(0xFF0C0D0D),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Enter your personal details to create account",
                    style: TextStyles.semiBold16.copyWith(
                      color: const Color(0xFF616A6B),
                    ),
                  ),
                  SizedBox(height: 16),
                  SocialLoginOptions(),
                  SizedBox(height: 24),
                  OrDivider(),
                  SizedBox(height: 24),
CustomSignupFormBody(),
                  SizedBox(height: 24),

                  
       
                  TermsAndConditions(
                    onChanged: (p0) {
                      setState(() {
                        isChecked = p0;
                      });
                    },
                  ),
                  SizedBox(height: 42),
                  CustomBotton(
                    title: "Sign Up",
                    ontap: () {
                      final isValid = formKey.currentState?.validate() ?? false;

                      if (isValid) {
                        formKey.currentState!.save();

                        if (!isChecked) {
                          buildErrorBar(
                            context,
                            "لم توافق على الشروط والأحكام",
                          );
                          return;
                        }
                      } else {
                        setState(() {
                          autovalidateMode = AutovalidateMode.always;
                        });
                      }
                    },
                  ),

                  SizedBox(height: 26),
               Center(
                 child: TextActionPrompt(
                   leadingText: "Already have an account?  ",
                   actionText: "Login",
                   onTap: () {
                     Navigator.pop(context);
                   },
                   leadingTextStyle: TextStyles.semiBold16.copyWith(
                     color: ColorsManager.hintTextColor,
                     fontFamily: 'Cairo',
                   ),
                   actionTextStyle: TextStyles.semiBold16.copyWith(
                     color: ColorsManager.primaryColor,
                     fontFamily: 'Cairo',
                   ),
                 ),
               ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
