import 'package:flutter/material.dart';

class RideRequestCard extends StatelessWidget {
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final int timeLeft;
  final Map ride;

  const RideRequestCard({
    super.key,
    required this.onAccept,
    required this.onReject,
    required this.timeLeft,
    required this.ride,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ride["pickupAddress"],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text("Drop : ${ride["dropAddress"]}"),

            Text("Fare : ₹${ride["estimatedFare"]}"),

            Text("Distance : ${ride["estimatedDistanceKm"]} km"),

            Text("Duration : ${ride["estimatedDurationMinutes"]} mins"),

            Text("Vehicle : ${ride["vehicleTypeName"]}"),

            Text("Status : ${ride["status"]}"),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onAccept,
                    child: const Text("Accept"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onReject,
                    child: const Text("Reject"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
