import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:livescoreapp/analytics_route_observer.dart';
import 'package:livescoreapp/crashlytics_route_observer.dart';
import 'package:livescoreapp/screen/home_screen.dart';
import 'package:livescoreapp/screen/sign_in_screen.dart';
import 'package:livescoreapp/screen/sign_up_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
          if (snapshot.hasData) {
            return HomeScreen();
          }
          return SignInScreen();
        },
      ),
      navigatorObservers: [
        CrashlyticsRouteObserver(),
        AnalyticsRouteObserver(),
      ],
      routes: {
        '/sign-in': (_) => SignInScreen(),
        '/sign-up': (_) => SignUpScreen(),
        '/home': (_) => HomeScreen(),
      },
      // onGenerateRoute: (settings) {
      //   Widget widget = SizedBox();

      //   switch (settings.name) {
      //     case '/sign-in':
      //       widget = SignInScreen();

      //     case '/sign-up':
      //       widget = SignUpScreen();

      //     case '/home':
      //       widget = HomeScreen();
      //   }
      //   return MaterialPageRoute(builder: (context) => widget);
      //},
    );
  }
}
