import 'package:flutter/material.dart';
import 'package:playground/screens/auth-screens/splash_screen.dart';
import 'package:playground/screens/dasboard/agm.dart';
import 'package:playground/screens/dasboard/loans.dart';
import 'package:playground/screens/dasboard/members.dart';
import 'package:playground/screens/dasboard/welfare.dart';

class RouteConfig {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case '/welfare':
        return MaterialPageRoute(builder: (_) => WelfareScreen());
      case '/members':
        return MaterialPageRoute(builder: (_) => MembersScreen());
      case '/loans':
        return MaterialPageRoute(builder: (_) => LoansScreen());
      case '/agm':
        return MaterialPageRoute(builder: (_) => AgmScreen());

      // Handle unknown routes
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Page Not Found')),
            body: const Center(child: Text('404 - Page Not Found')),
          ),
        );
    }
  }
}
