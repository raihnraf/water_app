import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_vibe/app.dart';
import 'package:hello_vibe/injection_container.dart';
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
