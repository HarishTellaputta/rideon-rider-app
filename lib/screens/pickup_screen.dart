import 'package:flutter/material.dart';

class PickupScreen extends StatelessWidget {
  const PickupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pickup Location"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // Map Placeholder
          Container(
            height: 280,
            width: double.infinity,
            color: Colors.grey.shade300,
            child: const Center(
              child: Icon(
                Icons.map,
                size: 80,
                color: Colors.grey,
              ),
            ),
          ),


          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Pickup Details",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),


                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person),
                      ),

                      title: const Text(
                        "Ramesh Kumar",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: const Text(
                        "📍 MG Road, Khammam",
                      ),
                    ),
                  ),


                  const SizedBox(height: 10),


                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.timer),

                      title: const Text(
                        "2.5 KM away",
                      ),

                      subtitle: const Text(
                        "Approx 8 minutes",
                      ),
                    ),
                  ),


                  const Spacer(),


                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.navigation),

                      label: const Text(
                        "Navigate to Pickup",
                      ),

                      onPressed: () {

                      },

                    ),
                  ),


                  const SizedBox(height: 12),


                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      onPressed: () {

                        Navigator.pushNamed(
                          context,
                          "/reachedPickup",
                        );

                      },

                      child: const Text(
                        "Reached Pickup",
                      ),

                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}