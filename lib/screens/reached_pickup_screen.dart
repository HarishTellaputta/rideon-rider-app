import 'package:flutter/material.dart';

class ReachedPickupScreen extends StatelessWidget {
  const ReachedPickupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reached Pickup"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Location Status
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.location_on,
                    size: 60,
                    color: Colors.green,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "You have reached pickup location",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),


            const SizedBox(height: 20),


            const Text(
              "Passenger Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),


            const SizedBox(height: 10),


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
                  "Pickup: MG Road, Khammam",
                ),

                trailing: IconButton(
                  icon: const Icon(Icons.call),
                  onPressed: () {},
                ),
              ),
            ),


            const SizedBox(height: 20),


            // OTP Verification
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Text(
                      "Ask passenger for OTP",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),


                    Row(
                      children: [

                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,

                            decoration: InputDecoration(
                              hintText: "Enter OTP",
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),
            ),



            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  Navigator.pushNamed(
                    context,
                    "/rideStarted",
                  );

                },

                child: const Text(
                  "Start Ride",
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}