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
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,

        title: const Text(
          "Ride Completed",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),

        centerTitle: true,

        // Prevent going back into completed ride
        leading: const SizedBox.shrink(),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),

          child: Column(
            children: [
              // ------------------------------------------------
              // SUCCESS SECTION
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal: 20,
                ),

                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(22),
                ),

                child: Column(
                  children: [
                    Container(
                      width: 86,
                      height: 86,

                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        shape: BoxShape.circle,

                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.15),
                            blurRadius: 18,
                            spreadRadius: 3,
                          ),
                        ],
                      ),

                      child: Container(
                        margin: const EdgeInsets.all(8),

                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.check_rounded,
                          size: 48,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Ride Completed!",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Trip completed successfully",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 13),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 15,
                            color: Colors.green.shade700,
                          ),

                          const SizedBox(width: 5),

                          Text(
                            "TRIP SUCCESSFULLY CLOSED",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              color: Colors.green.shade800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ------------------------------------------------
              // EARNINGS CARD
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Text(
                      "Trip Fare",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "₹$fare",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Colors.green.shade700,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Text(
                        "Cash / UPI",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ------------------------------------------------
              // TRIP DETAILS
              // ------------------------------------------------
              Align(
                alignment: Alignment.centerLeft,

                child: const Text(
                  "Trip Summary",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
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
                      color: Colors.black.withOpacity(0.035),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    // Route
                    _buildLocation(
                      icon: Icons.radio_button_checked,
                      color: Colors.green.shade600,
                      label: "PICKUP",
                      address: pickup,
                      showLine: true,
                    ),

                    _buildLocation(
                      icon: Icons.location_on_rounded,
                      color: Colors.red.shade600,
                      label: "DROP",
                      address: drop,
                      showLine: false,
                    ),

                    const SizedBox(height: 8),

                    const Divider(),

                    const SizedBox(height: 8),

                    // Stats
                    Row(
                      children: [
                        Expanded(
                          child: _buildStat(
                            Icons.route_rounded,
                            "$distance KM",
                            "Distance",
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 38,
                          color: Colors.grey.shade200,
                        ),

                        Expanded(
                          child: _buildStat(
                            Icons.timer_outlined,
                            "$duration min",
                            "Duration",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ------------------------------------------------
              // RIDE ID
              // ------------------------------------------------
              if (rideUuid.toString().isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        "Ride ID",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      Flexible(
                        child: Text(
                          rideUuid.toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 18),

              // ------------------------------------------------
              // NEXT RIDE MESSAGE
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Row(
                  children: [
                    Icon(
                      Icons.directions_car_filled_rounded,
                      color: Colors.blue.shade700,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Ready for the next ride?",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 3),

                          Text(
                            "Go back to home and wait for new requests.",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ------------------------------------------------
              // HOME BUTTON
              // ------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 56,

                child: ElevatedButton.icon(
                  icon: const Icon(Icons.home_rounded),

                  label: const Text(
                    "Back to Home",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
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

  Widget _buildStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 19, color: Colors.blue.shade700),

        const SizedBox(height: 5),

        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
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
    );
  }
}
