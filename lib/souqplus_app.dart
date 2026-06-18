import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:souqplus_customer_app/core/themes/color_manager.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:souqplus_customer_app/features/authentication/login_screen.dart';
import 'package:souqplus_customer_app/features/on_boarding/on_boarding_screen.dart';

class SouqPlusApp extends StatelessWidget {
  final bool onBoarding;
  const SouqPlusApp({super.key, required this.onBoarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'SouqPlus App',
        debugShowCheckedModeBanner: false,
        supportedLocales: const [
          Locale('ar', 'AE'), // العربية
          //Locale('en', 'US'), // الإنجليزية
        ],

        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        // RTL + Arabic locale for DateFormat
        locale: const Locale('ar', 'AE'),
        builder: (context, widget) =>
            Directionality(textDirection: TextDirection.rtl, child: widget!),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: ColorsManager.mainColor),
          useMaterial3: true,
          fontFamily: 'Cairo',
        ),
        //home: onBoarding ? const LoginScreen() : const OnBoardingScreen(),
        home: OnBoardingScreen(),
      ),
    );
  }
}
