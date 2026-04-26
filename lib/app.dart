import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/theme/app_theme.dart';
import 'package:water_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:water_app/injection_container.dart';
import 'package:water_app/routing/app_router.dart';

class TkrCustomerApp extends StatelessWidget {
  const TkrCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>.value(
      value: sl<AuthCubit>(),
      child: MaterialApp.router(
        title: 'TKR SuperApp',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
