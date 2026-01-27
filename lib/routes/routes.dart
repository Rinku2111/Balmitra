import 'package:flutter/material.dart';

import '../Speshscreen/speshscreen.dart';


// import other screens like this:
// import 'home/home_screen.dart';
// import 'login/login_screen.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';

  // Routes map
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => SplashScreen(),

    // Example future screens:
    // home: (context) => HomeScreen(),
    // login: (context) => LoginScreen(),
  };
}
