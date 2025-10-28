import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sao/feature/chat/screens/home_screen/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // Set default locale to Arabic for RTL support"
      locale: const Locale('ar'),
      // Specify supported languages
      supportedLocales: const [Locale('ar', 'SA'), Locale('en', 'US')],

      // Activate localization
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
