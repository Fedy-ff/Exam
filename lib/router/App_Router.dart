
import 'package:flutter/material.dart';
import 'package:foodgo/Screens/Home_page_screen.dart';
import 'package:foodgo/Screens/Login_screen.dart';
import 'package:foodgo/Screens/Main_Screen.dart';
import 'package:foodgo/Screens/Onboarding_screen01.dart';
import 'package:foodgo/Screens/Splash_Screen.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings)  {
    switch (settings.name) {
           case '/splash':
        return MaterialPageRoute(builder: (context) => SplashScreen());
         case '/g':
        return MaterialPageRoute(builder: (context) => OnboardingScreen1());
         case '/main':
        return MaterialPageRoute(builder: (context) => MainScreen());
        
       case '/home':
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case '/login':
        return MaterialPageRoute(builder: (context) => LoginScreen());
      default:
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(body: Center(child: Text('bunday screen mavjud emas'))),
        );
    }
  }
}
