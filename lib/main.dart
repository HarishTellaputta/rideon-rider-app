import 'package:flutter/material.dart';
import 'package:rideon_driver_app/screens/home_screen.dart';
import 'package:rideon_driver_app/screens/login_screen.dart';
import 'package:rideon_driver_app/screens/pickup_screen.dart';
import 'package:rideon_driver_app/screens/reached_pickup_screen.dart';
import 'package:rideon_driver_app/screens/ride_started_screen.dart';
import 'package:rideon_driver_app/screens/splash_screen.dart';
import 'package:rideon_driver_app/screens/main_screen.dart';
import 'package:rideon_driver_app/screens/ride_completed_screen.dart';

void main() {
  runApp(const RideOnDriverApp());
}

class RideOnDriverApp extends StatelessWidget {
  const RideOnDriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RideOn Driver',
      theme: ThemeData(primarySwatch: Colors.blue),

      initialRoute: "/",

      routes: {
        "/": (context) => const SplashScreen(),
        "/login": (context) => const LoginScreen(),
        "/main": (context) => MainScreen(),

        "/pickup": (context) => const PickupScreen(),
        "/reachedPickup": (context) => const ReachedPickupScreen(),
        "/rideStarted": (context) {
          final ride = ModalRoute.of(context)!.settings.arguments as Map;
          return RideStartedScreen(ride: ride);
        },
        "/rideCompleted": (context) {
          final ride =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;

          return RideCompletedScreen(ride: ride);
        },
      },
    );
  }
}
