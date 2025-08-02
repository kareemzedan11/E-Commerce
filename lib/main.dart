 import 'package:ecommerceapp/core/utils/routes_manger.dart';
import 'package:flutter/material.dart';

void main() => runApp(EcommerceApp());


class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "Cairo",
      ),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) => RoutesManger.route(settings),
      initialRoute: RoutesManger.splashView,
    );
  }
}