import 'package:flutter/cupertino.dart';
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
    return CupertinoApp(
      title: 'App Diseño UI',
      debugShowCheckedModeBanner: false,
      // El tema se adapta automáticamente al modo del sistema (claro / oscuro)
      theme: AppColors.lightTheme,
      // CupertinoApp requiere que routes incluya '/' (Navigator.defaultRouteName)
      initialRoute: '/',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate, // necesario para intl/DateFormat
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('es', 'ES'),
        Locale('en', 'US'),
      ],
      routes: {
        '/':                 (context) => const LoginScreen(), // ruta por defecto
        '/login':            (context) => const LoginScreen(),
        '/main_menu':        (context) => const MainMenuScreen(),
        '/register_product': (context) => const ProductRegistrationScreen(),
        '/list_product':     (context) => ProductListScreen(),
        '/profile':          (context) => const ProfileScreen(),
      },
    );
  }
}
