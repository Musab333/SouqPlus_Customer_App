import 'package:flutter/material.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:souqplus_customer_app/features/authentication/login_screen.dart';
import 'package:souqplus_customer_app/features/on_boarding/on_boarding_screen.dart';

class SouqPlusApp extends StatelessWidget {
  final bool onBoarding;
  const SouqPlusApp({super.key, required this.onBoarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SouqPlus App',
      debugShowCheckedModeBanner: false,
      // RTL + Arabic locale for DateFormat
      locale: const Locale('ar'),
      builder: (context, widget) =>
          Directionality(textDirection: TextDirection.rtl, child: widget!),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: ColorsManager.mainColor),
        useMaterial3: true,
        fontFamily: 'Cairo',
      ),
      home: onBoarding ? const LoginScreen() : const OnBoardingScreen(),
      //home: const SouqPlusApp(),
    );
  }
}
