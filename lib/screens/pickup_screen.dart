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
      final arguments = ModalRoute.of(context)?.settings.arguments;

      if (arguments is Map<String, dynamic>) {
        ride = arguments;
      }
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("You are on the way to pickup"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to update arriving status"),
          behavior: SnackBarBehavior.floating,
        ),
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
      Navigator.pushNamed(context, "/reachedPickup", arguments: ride);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to update arrival status"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ride == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pickupAddress =
        ride!["pickupAddress"]?.toString() ?? "Pickup Location";

    final dropAddress = ride!["dropAddress"]?.toString() ?? "Drop Location";

    final distance = ride!["estimatedDistanceKm"]?.toString() ?? "0";

    final duration = ride!["estimatedDurationMinutes"]?.toString() ?? "0";

    final vehicle = ride!["vehicleTypeName"]?.toString() ?? "Vehicle";

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,

        title: const Text(
          "Pickup",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),

        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            // ------------------------------------------------
            // MAP AREA
            // ------------------------------------------------
            Container(
              height: 255,
              width: double.infinity,

              margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.grey.shade200,

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),

                child: Stack(
                  children: [
                    // Map placeholder
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.grey.shade200,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            Icons.map_rounded,
                            size: 65,
                            color: Colors.grey.shade400,
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Map Navigation",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 3),

                          Text(
                            "Live map will appear here",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Navigation badge
                    Positioned(
                      top: 14,
                      left: 14,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                            ),
                          ],
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.navigation_rounded,
                              size: 16,
                              color: Colors.blue.shade700,
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              "Navigate to pickup",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Distance badge
                    Positioned(
                      right: 14,
                      bottom: 14,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Text(
                              "$distance km",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              "$duration min",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ------------------------------------------------
            // DETAILS
            // ------------------------------------------------
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // Status
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: Row(
                        children: [
                          Icon(
                            Icons.navigation_rounded,
                            size: 20,
                            color: Colors.blue.shade700,
                          ),

                          const SizedBox(width: 9),

                          Expanded(
                            child: Text(
                              "Head to the pickup location",
                              style: TextStyle(
                                color: Colors.blue.shade800,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "Trip Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ------------------------------------------------
                    // ROUTE CARD
                    // ------------------------------------------------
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
                    // RIDE INFO
                    // ------------------------------------------------
                    Row(
                      children: [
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
                            "ETA",
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: _buildInfoCard(
                            Icons.two_wheeler_rounded,
                            vehicle,
                            "Vehicle",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // ------------------------------------------------
                    // ACTIONS
                    // ------------------------------------------------
                    SizedBox(
                      width: double.infinity,
                      height: 54,

                      child: ElevatedButton.icon(
                        onPressed: isArriving ? null : arriving,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.blue.shade300,
                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        icon: isArriving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.3,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.navigation_rounded),

                        label: Text(
                          isArriving ? "Updating..." : "I'm On The Way",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 54,

                      child: OutlinedButton.icon(
                        onPressed: isArrived ? null : arrived,

                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green.shade700,
                          disabledForegroundColor: Colors.green.shade300,

                          side: BorderSide(color: Colors.green.shade300),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),

                        icon: isArrived
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.3,
                                  color: Colors.green.shade600,
                                ),
                              )
                            : const Icon(Icons.location_on_rounded),

                        label: Text(
                          isArrived ? "Updating..." : "Reached Pickup",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Center(
                      child: Text(
                        "Confirm your arrival only when you reach the pickup point.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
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
                  height: 32,
                  margin: const EdgeInsets.only(top: 3),
                  color: Colors.grey.shade300,
                ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),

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
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 7),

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
          Icon(icon, size: 19, color: Colors.blue.shade700),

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
