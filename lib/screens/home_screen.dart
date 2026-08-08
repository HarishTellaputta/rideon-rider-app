import 'package:flutter/material.dart';
import 'package:rideon_driver_app/widgets/ride_request_card.dart';
import 'dart:async';
import '../services/rider_service.dart';
import '../services/location_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isOnline = false;
  int timeLeft = 15;
  Timer? timer; // Ride countdown
  Timer? locationTimer; // GPS updates
  bool isSendingLocation = false;
  final RiderService riderService = RiderService();
  final locationService = LocationService();

  String driverName = "";

  List rideRequests = [];
  bool isLoadingRequests = true;

  @override
  void initState() {
    super.initState();
    print("HomeScreen initState: ${hashCode}");
    loadProfile();
    loadAvailability();
    loadRideRequests();
    getLocation();
  }

  @override
  void dispose() {
    print("HomeScreen initState: ${hashCode}");
    timer?.cancel();
    locationTimer?.cancel();

    super.dispose();
  }

  Future<void> loadProfile() async {
    final response = await riderService.getProfile();

    print(response);

    if (response != null) {
      setState(() {
        driverName =
            "${response["data"]["firstName"]} ${response["data"]["lastName"]}";
      });
    }
  }

  Future<void> loadAvailability() async {
    final status = await riderService.getAvailability();

    if (status != null) {
      setState(() {
        isOnline = status == "ONLINE";
      });

      if (isOnline) {
        startLocationUpdates();
      } else {
        locationTimer?.cancel();
        locationTimer = null;
      }
    }
  }

  Future<void> loadRideRequests() async {
    final data = await riderService.getRideRequests();

    if (data != null) {
      setState(() {
        rideRequests = data;
        isLoadingRequests = false;
      });
    } else {
      setState(() {
        isLoadingRequests = false;
      });
    }
  }

  Future<void> sendLocation() async {
    if (isSendingLocation) {
      print("Location update already running");
      return;
    }

    isSendingLocation = true;

    try {
      final position = await locationService.getCurrentLocation();

      if (position == null) return;

      print("Sending Location...");

      await riderService.updateLocation(
        position.latitude,
        position.longitude,
        position.accuracy,
        position.speed * 3.6,
        position.heading,
      );
    } finally {
      isSendingLocation = false;
    }
  }

  void startLocationUpdates() {
    print("startLocationUpdates: ${hashCode}");
    if (locationTimer?.isActive ?? false) {
      print("Location timer already running");
      return;
    }

    print("Starting Location Timer");

    locationTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => sendLocation(),
    );
  }

  Future<void> getLocation() async {
    final position = await locationService.getCurrentLocation();

    if (position != null) {
      print(position.latitude);

      print(position.longitude);

      print(position.speed);

      print(position.heading);

      print(position.accuracy);
    }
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

            Text(
              driverName.isEmpty ? "Loading..." : driverName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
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
                      onPressed: () async {
                        String? status;

                        if (isOnline) {
                          status = await riderService.goOffline();

                          locationTimer?.cancel();
                        } else {
                          status = await riderService.goOnline();
                        }

                        if (status != null) {
                          setState(() {
                            isOnline = status == "ONLINE";
                          });
                        }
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

            isLoadingRequests
                ? const Center(child: CircularProgressIndicator())
                : rideRequests.isEmpty
                ? const Card(
                    child: Padding(
                      padding: EdgeInsets.all(25),
                      child: Center(child: Text("No Ride Requests")),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: rideRequests.length,
                    itemBuilder: (context, index) {
                      final ride = rideRequests[index];

                      return RideRequestCard(
                        ride: ride,
                        timeLeft: 15,
                        onAccept: () async {
                          final success = await riderService.acceptRide(
                            ride["rideUuid"],
                          );

                          if (!context.mounted) return;

                          if (success) {
                            print("Ride Accepted");

                            Navigator.pushNamed(
                              context,
                              "/pickup",
                              arguments: ride,
                            );
                          } else {
                            print("Failed to accept ride");

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Failed to accept ride"),
                              ),
                            );
                          }
                        },
                        onReject: () async {
                          final success = await riderService.rejectRide(
                            ride["rideUuid"],
                          );

                          if (success) {
                            print("Ride Rejected");

                            setState(() {
                              rideRequests.removeAt(index);
                            });
                          } else {
                            print("Reject Failed");
                          }
                        },
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
