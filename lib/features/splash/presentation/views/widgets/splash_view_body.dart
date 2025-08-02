import 'package:ecommerceapp/core/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';
 

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [SvgPicture.asset(Assets.assetsImagesIcPlant)],
        ),
        SvgPicture.asset(Assets.assetsImagesIcSplash),
        SvgPicture.asset(Assets.assetsImagesIcCircle,fit: BoxFit.fill,),
      ],
    );
  }
}
