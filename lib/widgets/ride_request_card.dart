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
    final int seconds = timeLeft.clamp(0, 999);

    final bool urgent = seconds <= 5;

    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: urgent ? Colors.red.shade200 : Colors.blue.shade100,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ------------------------------------------------
            // HEADER
            // ------------------------------------------------
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.notifications_active_rounded,
                        size: 17,
                        color: Colors.blue.shade700,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "NEW RIDE",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.blue.shade700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Countdown
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    color: urgent ? Colors.red.shade50 : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 17,
                        color: urgent
                            ? Colors.red.shade700
                            : Colors.orange.shade700,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "${seconds}s",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: urgent
                              ? Colors.red.shade700
                              : Colors.orange.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ------------------------------------------------
            // PICKUP
            // ------------------------------------------------
            _buildLocationRow(
              icon: Icons.radio_button_checked,
              iconColor: Colors.green.shade600,
              label: "PICKUP",
              address: ride["pickupAddress"]?.toString() ?? "Pickup location",
              showLine: true,
            ),

            // ------------------------------------------------
            // DROP
            // ------------------------------------------------
            _buildLocationRow(
              icon: Icons.location_on_rounded,
              iconColor: Colors.red.shade600,
              label: "DROP",
              address: ride["dropAddress"]?.toString() ?? "Drop location",
              showLine: false,
            ),

            const SizedBox(height: 18),

            // ------------------------------------------------
            // RIDE INFORMATION
            // ------------------------------------------------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),

              decoration: BoxDecoration(
                color: const Color(0xFFF7F9FC),
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: _buildInfoItem(
                      icon: Icons.currency_rupee_rounded,
                      title: "FARE",
                      value: "₹${ride["estimatedFare"] ?? "0"}",
                    ),
                  ),

                  _buildVerticalDivider(),

                  Expanded(
                    child: _buildInfoItem(
                      icon: Icons.route_rounded,
                      title: "DISTANCE",
                      value: "${ride["estimatedDistanceKm"] ?? "0"} km",
                    ),
                  ),

                  _buildVerticalDivider(),

                  Expanded(
                    child: _buildInfoItem(
                      icon: Icons.schedule_rounded,
                      title: "DURATION",
                      value: "${ride["estimatedDurationMinutes"] ?? "0"} min",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ------------------------------------------------
            // VEHICLE + STATUS
            // ------------------------------------------------
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,

                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(11),
                        ),

                        child: Icon(
                          Icons.two_wheeler_rounded,
                          color: Colors.blue.shade700,
                          size: 21,
                        ),
                      ),

                      const SizedBox(width: 9),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "VEHICLE",
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey.shade500,
                                letterSpacing: 0.7,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              ride["vehicleTypeName"]?.toString() ?? "Vehicle",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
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
                    ride["status"]?.toString() ?? "REQUESTED",
                    style: TextStyle(
                      color: Colors.green.shade700,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ------------------------------------------------
            // ACTION BUTTONS
            // ------------------------------------------------
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton(
                      onPressed: onReject,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade600,
                        side: BorderSide(color: Colors.red.shade200),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.close_rounded, size: 18),
                            SizedBox(width: 5),
                            Text(
                              "Reject",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: onAccept,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_rounded, size: 19),
                            SizedBox(width: 5),
                            Text(
                              "Accept Ride",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationRow({
    required IconData icon,
    required Color iconColor,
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
              Icon(icon, size: 19, color: iconColor),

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
            padding: const EdgeInsets.only(bottom: 14),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey.shade500,
                    letterSpacing: 0.9,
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

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.blue.shade700),

        const SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade500,
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          value,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,

          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(width: 1, height: 38, color: Colors.grey.shade300);
  }
}
