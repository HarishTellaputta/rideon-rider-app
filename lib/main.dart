import 'package:flutter/material.dart';
import 'package:rideon_driver_app/screens/pickup_screen.dart';
import 'package:rideon_driver_app/screens/reached_pickup_screen.dart';
import 'package:rideon_driver_app/screens/ride_started_screen.dart';

import 'screens/splash_screen.dart';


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

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),


      // App start screen
      home: const SplashScreen(),


      // Navigation routes
      routes: {

        "/pickup": (context) =>
            const PickupScreen(),

        "/reachedPickup": (context) =>
            const ReachedPickupScreen(),

        "/rideStarted": (context) =>
            const RideStartedScreen(),

      },

    );
  }
}