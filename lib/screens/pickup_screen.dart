import 'package:flutter/material.dart';
import '../services/rider_service.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen> {
  final RiderService riderService = RiderService();

  bool isArriving = false;
  bool isArrived = false;

  Map<String, dynamic>? ride;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (ride == null) {
      ride = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    }
  }

  Future<void> arriving() async {
    if (ride == null) return;

    final rideUuid = ride!["rideUuid"];

    setState(() {
      isArriving = true;
    });

    final success = await riderService.arrivingRide(rideUuid);

    if (!mounted) return;

    setState(() {
      isArriving = false;
    });

    if (success) {
      print("Driver is arriving");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You are on the way to pickup")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update arriving status")),
      );
    }
  }

  Future<void> arrived() async {
    if (ride == null) return;

    final rideUuid = ride!["rideUuid"];

    setState(() {
      isArrived = true;
    });

    final success = await riderService.arrivedRide(rideUuid);

    if (!mounted) return;

    setState(() {
      isArrived = false;
    });

    if (success) {
      print("Driver reached pickup");

      Navigator.pushNamed(context, "/reachedPickup", arguments: ride);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update arrival status")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ride == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pickupAddress = ride!["pickupAddress"] ?? "Pickup Location";
    final dropAddress = ride!["dropAddress"] ?? "Drop Location";
    final distance = ride!["estimatedDistanceKm"] ?? 0;
    final duration = ride!["estimatedDurationMinutes"] ?? 0;
    final vehicle = ride!["vehicleTypeName"] ?? "Vehicle";

    return Scaffold(
      appBar: AppBar(title: const Text("Pickup Location"), centerTitle: true),

      body: Column(
        children: [
          // Map Placeholder
          Container(
            height: 280,
            width: double.infinity,
            color: Colors.grey.shade300,
            child: const Center(
              child: Icon(Icons.map, size: 80, color: Colors.grey),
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
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: const Text(
                        "Passenger",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("📍 $pickupAddress"),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.timer),
                      title: Text("$distance KM away"),
                      subtitle: Text("Approx $duration minutes"),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.directions_bike),
                      title: Text(vehicle),
                      subtitle: Text("Drop: $dropAddress"),
                    ),
                  ),

                  const Spacer(),

                  // ARRIVING BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.navigation),
                      label: Text(
                        isArriving ? "Updating..." : "I'm On The Way",
                      ),
                      onPressed: isArriving ? null : arriving,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ARRIVED BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isArrived ? null : arrived,
                      child: Text(isArrived ? "Updating..." : "Reached Pickup"),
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
