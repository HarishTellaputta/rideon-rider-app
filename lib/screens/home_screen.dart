import 'package:flutter/material.dart';
import 'package:rideon_driver_app/widgets/ride_request_card.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isOnline = true;
  int timeLeft = 15;

  bool showRideRequest = true;

  Timer? timer;

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();

        setState(() {
          showRideRequest = false;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();

    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("RideOn Captain"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Greeting
            const Text(
              "Good Morning 👋",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),

            const SizedBox(height: 5),

            const Text(
              "Captain Harish",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            /// Online Status Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: isOnline ? Colors.green : Colors.red,
                          size: 14,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          isOnline ? "ONLINE" : "OFFLINE",
                          style: TextStyle(
                            color: isOnline ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isOnline = !isOnline;
                        });
                      },

                      child: Text(isOnline ? "Go Offline" : "Go Online"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            /// Dashboard Cards
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 4,

                    child: Padding(
                      padding: const EdgeInsets.all(20),

                      child: Column(
                        children: const [
                          Icon(
                            Icons.currency_rupee,
                            color: Colors.green,
                            size: 35,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "₹850",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text("Today's Earnings"),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Card(
                    elevation: 4,

                    child: Padding(
                      padding: const EdgeInsets.all(20),

                      child: Column(
                        children: const [
                          Icon(
                            Icons.directions_bike,
                            color: Colors.blue,
                            size: 35,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "8",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text("Today's Trips"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Ride Requests",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            showRideRequest
                ? RideRequestCard(
                    timeLeft: timeLeft,

                    onAccept: () {
                      timer?.cancel();

                      Navigator.pushNamed(context, "/pickup");
                    },

                    onReject: () {
                      timer?.cancel();

                      setState(() {
                        showRideRequest = false;
                      });
                    },
                  )
                : const Card(
                    child: Padding(
                      padding: EdgeInsets.all(30),

                      child: Center(
                        child: Text(
                          "No Ride Requests",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
