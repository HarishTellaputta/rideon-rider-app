import 'package:flutter/material.dart';
import '../services/rider_service.dart';

class ReachedPickupScreen extends StatefulWidget {
  const ReachedPickupScreen({super.key});

  @override
  State<ReachedPickupScreen> createState() =>
      _ReachedPickupScreenState();
}

class _ReachedPickupScreenState extends State<ReachedPickupScreen> {
  Map<String, dynamic>? ride;

  final TextEditingController otpController =
      TextEditingController();

  final RiderService riderService = RiderService();

  bool isStartingRide = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (ride == null) {
      ride =
          ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;
    }
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  Future<void> startRide() async {
    if (ride == null) return;

    final otp = otpController.text.trim();

    if (otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter passenger OTP"),
        ),
      );
      return;
    }

    final rideUuid = ride!["rideUuid"];

    print("Ride UUID: $rideUuid");
    print("Entered OTP: $otp");

    setState(() {
      isStartingRide = true;
    });

    try {
      final success = await riderService.startRide(
        rideUuid,
      );

      if (!mounted) return;

      if (success) {
        print("Ride Started Successfully");

        Navigator.pushNamed(
          context,
          "/rideStarted",
          arguments: ride,
        );
      } else {
        print("Failed to start ride");

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to start ride"),
          ),
        );
      }
    } catch (e) {
      print("Start Ride Error: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isStartingRide = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ride == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final pickupAddress =
        ride!["pickupAddress"] ?? "Pickup Location";

    final dropAddress =
        ride!["dropAddress"] ?? "Drop Location";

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
                  "Passenger",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Text(
                  "Pickup: $pickupAddress\n"
                  "Drop: $dropAddress",
                ),

                trailing: IconButton(
                  icon: const Icon(Icons.call),
                  onPressed: () {
                    // Call functionality later
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Ask passenger for OTP",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: otpController,
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        hintText: "Enter OTP",

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed:
                    isStartingRide ? null : startRide,

                child: isStartingRide
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text("Start Ride"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}