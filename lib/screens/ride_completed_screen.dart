import 'package:flutter/material.dart';

class RideCompletedScreen extends StatelessWidget {
  final Map<String, dynamic> ride;
    

  const RideCompletedScreen({super.key, required this.ride});

  @override
  Widget build(BuildContext context) {
    final fare = ride["estimatedFare"] ?? 0;
    final distance = ride["estimatedDistanceKm"] ?? 0;
    final duration = ride["estimatedDurationMinutes"] ?? 0;

    final pickup = ride["pickupAddress"] ?? "Pickup Location";

    final drop = ride["dropAddress"] ?? "Drop Location";

    final rideUuid = ride["rideUuid"] ?? "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ride Completed"),
        centerTitle: true,
         leading: const SizedBox.shrink(),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const SizedBox(height: 20),

            // Success Icon
            Container(
              height: 100,
              width: 100,

              decoration: BoxDecoration(
                color: Colors.green.shade100,
                shape: BoxShape.circle,
              ),

              child: const Icon(Icons.check, size: 60, color: Colors.green),
            ),

            const SizedBox(height: 20),

            const Text(
              "Ride Completed!",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Trip completed successfully",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Fare Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    const Text(
                      "Trip Fare",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "₹$fare",
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      "Cash / UPI",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Trip Details
            Card(
              elevation: 3,

              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Trip Details",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ListTile(
                      contentPadding: EdgeInsets.zero,

                      leading: const Icon(
                        Icons.location_on,
                        color: Colors.green,
                      ),

                      title: const Text("Pickup"),

                      subtitle: Text(pickup),
                    ),

                    const Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,

                      leading: const Icon(Icons.flag, color: Colors.red),

                      title: const Text("Drop"),

                      subtitle: Text(drop),
                    ),

                    const Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,

                      leading: const Icon(Icons.route, color: Colors.blue),

                      title: const Text("Distance"),

                      subtitle: Text("$distance KM"),
                    ),

                    const Divider(),

                    ListTile(
                      contentPadding: EdgeInsets.zero,

                      leading: const Icon(Icons.timer, color: Colors.orange),

                      title: const Text("Duration"),

                      subtitle: Text("$duration minutes"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Ride ID
            if (rideUuid.toString().isNotEmpty)
              Text(
                "Ride ID: $rideUuid",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),

            const SizedBox(height: 30),

            // Back Home
            SizedBox(
              width: double.infinity,

              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),

                label: const Text(
                  "Back to Home",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/main",
                    (route) => false,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
