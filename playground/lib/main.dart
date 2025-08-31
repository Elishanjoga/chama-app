import 'package:flutter/material.dart';
import 'package:playground/configs/route.dart';
import 'package:playground/screens/auth-screens/splash_screen.dart';
// import 'screens/auth-screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF40754E), // Custom green color
          brightness: Brightness.light,
        ),
      ),
      home: const SplashScreen(),
      onGenerateRoute: RouteConfig.generateRoute,
    );
  }
}
