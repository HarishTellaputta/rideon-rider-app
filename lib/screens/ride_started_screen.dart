import 'package:flutter/material.dart';
import '../services/rider_service.dart';

class RideStartedScreen extends StatelessWidget {
  final Map ride;

  RideStartedScreen({super.key, required this.ride});

  final RiderService riderService = RiderService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ride Started"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Column(
                children: [
                  Icon(Icons.directions_bike, size: 60, color: Colors.blue),

                  SizedBox(height: 10),

                  Text(
                    "Ride is in progress",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),

                    title: Text(ride["customerName"] ?? "Passenger"),

                    subtitle: const Text("Passenger"),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.location_on),

                    title: const Text("Pickup"),

                    subtitle: Text(ride["pickupAddress"] ?? ""),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.flag),

                    title: const Text("Drop Location"),

                    subtitle: Text(ride["dropAddress"] ?? ""),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () async {
                  final success = await riderService.completeRide(
                    ride["rideUuid"],
                  );

                  if (success) {
                    print("Ride Completed Successfully");

                    Navigator.pushNamed(
                      context,
                      "/rideCompleted",
                      arguments: ride,
                    );
                  } else {
                    print("Failed to complete ride");

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to complete ride")),
                    );
                  }
                },

                child: const Text("Complete Ride"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
