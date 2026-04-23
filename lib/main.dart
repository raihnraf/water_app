import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:water_app/app.dart';
import 'package:water_app/injection_container.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  configureDependencies();
  runApp(const TkrCustomerApp());
}
