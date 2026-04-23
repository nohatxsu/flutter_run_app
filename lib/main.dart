import 'package:flutter/material.dart';
import 'package:flutter_run_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


//------------------------------------
void main() async{
  // ----ตั้งค่าการใช้งาน supabase ที่จะทำงาน----
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jdugxxiaefejtebkainw.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpkdWd4eGlhZWZlanRlYmthaW53Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY5MTYxODUsImV4cCI6MjA5MjQ5MjE4NX0.2tKZoOtlSwuyDjhyl5c_4YTpczkICxhDtx93mRuZ-kE',
  );

  runApp(
    FlutterRunApp()
  );
}

//------------------------------------
class FlutterRunApp extends StatefulWidget {
  const FlutterRunApp({super.key});

  @override
  State<FlutterRunApp> createState() => _FlutterRunAppState();
}

class _FlutterRunAppState extends State<FlutterRunApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        )
      ),
    );
  }
}
