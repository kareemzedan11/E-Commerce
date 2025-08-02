import 'package:ecommerceapp/core/utils/assets_manager.dart';
import 'package:ecommerceapp/features/auth/presentation/views/widgets/social_login_button.dart';
import 'package:flutter/material.dart';

class SocialLoginOptions extends StatelessWidget {
  const SocialLoginOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SocialLoginButton(
          label: "Google",
          iconPath: Assets.assetsImagesIcGoogle,
          onPressed: () {
            print("Google login");
          },
        ),
        Spacer(),
        SocialLoginButton(
          label: "Apple",
          iconPath: Assets.assetsImagesIcApple,
          onPressed: () {
            print("Apple login");
          },
        ),
      ],
    );
  }
}
