import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/constants/app_router.dart';
import 'core/themes/app_theme.dart';

class HarmonyApp extends StatelessWidget {
  const HarmonyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
