import 'package:flutter/material.dart';

class RideRequestCard extends StatelessWidget {
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final int timeLeft;

  const RideRequestCard({
    super.key,
    required this.onAccept,
    required this.onReject,
    required this.timeLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "New Ride Request",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const Divider(height: 30),

            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "⏳ $timeLeft sec",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Row(
              children: [
                Icon(Icons.my_location, color: Colors.green),
                SizedBox(width: 10),
                Expanded(
                  child: Text("Bus Stand", style: TextStyle(fontSize: 18)),
                ),
              ],
            ),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(Icons.location_on, color: Colors.red),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Railway Station",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Icon(Icons.currency_rupee, color: Colors.green),
                    SizedBox(height: 5),
                    Text(
                      "₹120",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.route, color: Colors.orange),
                    SizedBox(height: 5),
                    Text(
                      "4.5 km",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.person, color: Colors.blue),
                    SizedBox(height: 5),
                    Text(
                      "Harish",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onReject,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Reject"),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    onPressed: onAccept,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Accept"),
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
