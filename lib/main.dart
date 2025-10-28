import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sao/feature/chat/screens/home_screen/home_screen.dart';
=======
import 'package:sao/feature/auth/screens/login_in_screen.dart';
import 'package:sao/feature/auth/screens/sign_up_screen.dart';
import 'package:sao/feature/chat/screens/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
>>>>>>> dd10e8fb811f123ac3e7c0e7ae441f5d4dbd2b4f

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://rxooswgksnwhtpsdwsqm.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ4b29zd2drc253aHRwc2R3c3FtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE2Mzc1NzcsImV4cCI6MjA3NzIxMzU3N30.Au0W8Z2ATRO8y0p546qKDuIPwcjrdxNxzJ4xkdEhRLQ',
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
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
=======
    return MaterialApp(
      home: LoginInScreen(),
>>>>>>> dd10e8fb811f123ac3e7c0e7ae441f5d4dbd2b4f
      debugShowCheckedModeBanner: false,
    );
  }
}
