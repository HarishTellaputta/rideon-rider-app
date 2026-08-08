import 'package:flutter/material.dart';
import '../services/rider_service.dart';

class RideStartedScreen extends StatefulWidget {
  final Map ride;

  const RideStartedScreen({super.key, required this.ride});

  @override
  State<RideStartedScreen> createState() => _RideStartedScreenState();
}

class _RideStartedScreenState extends State<RideStartedScreen> {
  final RiderService riderService = RiderService();

  bool isCompletingRide = false;

  Future<void> completeRide() async {
    if (isCompletingRide) return;

    setState(() {
      isCompletingRide = true;
    });

    try {
      final success = await riderService.completeRide(widget.ride["rideUuid"]);

      if (!mounted) return;

      if (success) {
        Navigator.pushNamed(context, "/rideCompleted", arguments: widget.ride);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to complete ride"),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isCompletingRide = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ride = widget.ride;

    final customerName = ride["customerName"]?.toString() ?? "Passenger";

    final pickupAddress =
        ride["pickupAddress"]?.toString() ?? "Pickup Location";

    final dropAddress = ride["dropAddress"]?.toString() ?? "Drop Location";

    final fare = ride["estimatedFare"]?.toString() ?? "0";

    final distance = ride["estimatedDistanceKm"]?.toString() ?? "0";

    final duration = ride["estimatedDurationMinutes"]?.toString() ?? "0";

    final vehicle = ride["vehicleTypeName"]?.toString() ?? "Vehicle";

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,

        title: const Text(
          "Ride in Progress",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),

        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ------------------------------------------------
              // ACTIVE RIDE HEADER
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.blue.shade500],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Container(
                      width: 68,
                      height: 68,

                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        Icons.directions_car_filled_rounded,
                        size: 36,
                        color: Colors.blue.shade700,
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      "Ride is in progress",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Drive safely and follow the route",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 8,
                            color: Colors.greenAccent,
                          ),

                          SizedBox(width: 6),

                          Text(
                            "ACTIVE TRIP",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------
              // PASSENGER
              // ------------------------------------------------
              const Text(
                "Passenger",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
              ),

              const SizedBox(height: 10),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,

                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        Icons.person_rounded,
                        size: 28,
                        color: Colors.blue.shade700,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            customerName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "Passenger",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Text(
                        "ON TRIP",
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------
              // ROUTE
              // ------------------------------------------------
              const Text(
                "Trip Route",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
              ),

              const SizedBox(height: 10),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    _buildLocation(
                      icon: Icons.radio_button_checked,
                      color: Colors.green.shade600,
                      label: "PICKUP",
                      address: pickupAddress,
                      showLine: true,
                    ),

                    _buildLocation(
                      icon: Icons.location_on_rounded,
                      color: Colors.red.shade600,
                      label: "DROP",
                      address: dropAddress,
                      showLine: false,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ------------------------------------------------
              // RIDE SUMMARY
              // ------------------------------------------------
              Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      Icons.currency_rupee_rounded,
                      "₹$fare",
                      "Fare",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _buildInfoCard(
                      Icons.route_rounded,
                      "$distance km",
                      "Distance",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _buildInfoCard(
                      Icons.timer_outlined,
                      "$duration min",
                      "Duration",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // VEHICLE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,

                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(11),
                      ),

                      child: Icon(
                        Icons.two_wheeler_rounded,
                        color: Colors.blue.shade700,
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "Vehicle",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),

                    const Spacer(),

                    Text(
                      vehicle,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ------------------------------------------------
              // COMPLETE RIDE
              // ------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: isCompletingRide ? null : completeRide,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,

                    disabledBackgroundColor: Colors.green.shade300,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  child: isCompletingRide
                      ? const SizedBox(
                          width: 24,
                          height: 24,

                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Icon(Icons.flag_circle_rounded, size: 25),

                            SizedBox(width: 8),

                            Text(
                              "Complete Ride",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: Text(
                  "Complete the ride only after reaching the destination.",
                  textAlign: TextAlign.center,

                  style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocation({
    required IconData icon,
    required Color color,
    required String label,
    required String address,
    required bool showLine,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        SizedBox(
          width: 22,

          child: Column(
            children: [
              Icon(icon, size: 19, color: color),

              if (showLine)
                Container(
                  width: 2,
                  height: 34,
                  margin: const EdgeInsets.only(top: 3),
                  color: Colors.grey.shade300,
                ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 13),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey.shade500,
                    letterSpacing: 0.8,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  address,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 5),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        children: [
          Icon(icon, size: 18, color: Colors.blue.shade700),

          const SizedBox(height: 6),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
