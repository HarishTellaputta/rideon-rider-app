import 'package:flutter/material.dart';

class RideStartedScreen extends StatelessWidget {
  const RideStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ride Started"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Ride Status
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.directions_bike,
                    size: 60,
                    color: Colors.blue,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Ride is in progress",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),


            const SizedBox(height: 20),


            // Map Placeholder
            Container(
              height: 220,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Center(
                child: Icon(
                  Icons.map,
                  size: 80,
                  color: Colors.grey,
                ),
              ),
            ),


            const SizedBox(height: 20),


            const Text(
              "Ride Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 10),


            Card(
              child: Column(
                children: [

                  ListTile(
                    leading: const Icon(Icons.person),

                    title: const Text(
                      "Ramesh Kumar",
                    ),

                    subtitle: const Text(
                      "Passenger",
                    ),
                  ),


                  const Divider(),


                  ListTile(
                    leading: const Icon(Icons.location_on),

                    title: const Text(
                      "Pickup",
                    ),

                    subtitle: const Text(
                      "MG Road, Khammam",
                    ),
                  ),


                  const Divider(),


                  ListTile(
                    leading: const Icon(Icons.flag),

                    title: const Text(
                      "Drop Location",
                    ),

                    subtitle: const Text(
                      "Bus Stand, Khammam",
                    ),
                  ),

                ],
              ),
            ),



            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  // Later connect complete ride API

                },

                child: const Text(
                  "Complete Ride",
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}