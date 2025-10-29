import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sao/feature/auth/screens/sign_up_screen.dart';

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
    return MaterialApp(
      // Set default locale to Arabic for RTL support"
      locale: const Locale('ar'),
      // Specify supported languages
      supportedLocales: const [Locale('ar', 'SA'), Locale('en', 'US')],

      // Activate localization
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: SignUpScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
