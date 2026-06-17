import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_file.dart';
import 'package:souqplus_customer_app/core/Cache/cache_helper.dart';
import 'package:souqplus_customer_app/core/database/sqliteDB.dart';
import 'package:souqplus_customer_app/souqplus_app.dart';

// Entry point of the application
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Database
  //await SQLiteDatabase().database;
  // Initialize Cache
  await CacheHelper.init();
  // Initialize date formatting for Arabic locale
  //await initializeDateFormatting('ar');
  await initializeDateFormatting('ar', 'dd/MM/yyyy');
  final bool onBoarding =
      CacheHelper.sharedPreferences.getBool('onboarding') ?? false;
  // Run the app with the onboarding status
  runApp(SouqPlusApp(onBoarding: onBoarding));
}
