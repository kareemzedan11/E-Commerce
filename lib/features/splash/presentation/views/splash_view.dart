import 'package:ecommerceapp/core/utils/routes_manger.dart';
import 'package:ecommerceapp/features/splash/presentation/views/widgets/splash_view_body.dart';
import 'package:flutter/material.dart';
 
class SplashView extends StatefulWidget {
  const SplashView({super.key});

   static const String splashView = 'splash'; 

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
 
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
 
 
     Navigator.of(context).pushReplacementNamed(RoutesManger.signupView);
 
    });
  } 
 
 
  Widget build(BuildContext context) {
    return   Container(
      height: double.infinity,
      width: double.infinity,
      color: Colors.white,
      child: SplashViewBody(),
  
    );
  }
}