import 'package:flutter/material.dart';
import 'package:hello_vibe/core/theme/app_theme.dart';
import 'package:hello_vibe/routing/app_router.dart';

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
