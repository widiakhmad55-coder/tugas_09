import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sesi05/pages/login.dart';
import 'package:sesi05/providers/cart_provider.dart';
import 'package:sesi05/theme/app_theme.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:flutter/foundation.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Future<void> main() async {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }
  }

  runApp(
    ChangeNotifierProvider( 
      create: (context) => CartProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
