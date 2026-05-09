import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:semana08_pantallas/screens/login_screen.dart';
import 'package:semana08_pantallas/screens/main_menu_screen.dart';
import 'package:semana08_pantallas/screens/product_list_screen.dart';
import 'package:semana08_pantallas/screens/product_registration_screen.dart';
import 'package:semana08_pantallas/screens/profile_screen.dart';
import 'package:semana08_pantallas/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Diseño UI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/login',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('es', 'ES'), // Español
        Locale('en', 'US'), // Inglés
      ],
      routes: {
        '/login': (context) => const LoginScreen(),
        '/main_menu': (context) => const MainMenuScreen(),
        '/register_product': (context) => const ProductRegistrationScreen(),
        '/list_product': (context) => ProductListScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
