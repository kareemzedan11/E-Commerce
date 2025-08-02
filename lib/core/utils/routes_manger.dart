import 'package:ecommerceapp/features/auth/presentation/views/signup_view.dart';
import 'package:ecommerceapp/features/splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';
 

class RoutesManger {

  static const String splashView = '/';
  static const String signupView = '/signupView';
  static Route<dynamic> route(RouteSettings settings) {
    switch (settings.name) {
      case splashView:
        return MaterialPageRoute(builder: (_) => const SplashView());
        case  signupView:
        return MaterialPageRoute(builder: (_) => const SignupView());
      default:
        return MaterialPageRoute(builder: (_) => const Placeholder());
      
 
    }
  }
}
