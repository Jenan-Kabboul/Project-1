import 'package:flutter/material.dart';
import 'package:project1/confige/service_locater.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:project1/view/logo_page.dart';
import 'package:project1/view/splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  //WindowsVideoPlatform.register();
  WidgetsFlutterBinding.ensureInitialized();
  await setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:
      LogoPage()
          // About_us_page   (),
          // servicelocator.get<SharedPreferences>().getString('token') == null
          //     ? const SplashPage()
          //     : const BottomNavbarPage(),
    );
  }
}
