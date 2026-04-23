import 'package:flutter/material.dart';
import 'package:water_app/core/theme/app_theme.dart';
import 'package:water_app/routing/app_router.dart';

class TkrCustomerApp extends StatelessWidget {
  const TkrCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TKR SuperApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}
