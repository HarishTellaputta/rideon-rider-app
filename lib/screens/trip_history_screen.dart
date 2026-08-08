import 'package:flutter/material.dart';

import '../services/rider_service.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() => _TripHistoryScreenState();
}

class _TripHistoryScreenState extends State<TripHistoryScreen> {
  final RiderService riderService = RiderService();

  List rides = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    final data = await riderService.getRideHistory();

    if (!mounted) return;

    if (data != null) {
      setState(() {
        rides = data;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  Color getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case "COMPLETED":
        return Colors.green;

      case "CANCELLED":
      case "CANCELED":
        return Colors.red;

      case "ONGOING":
      case "IN_PROGRESS":
        return Colors.orange;

      default:
        return Colors.blue;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status.toUpperCase()) {
      case "COMPLETED":
        return Icons.check_circle_rounded;

      case "CANCELLED":
      case "CANCELED":
        return Icons.cancel_rounded;

      case "ONGOING":
      case "IN_PROGRESS":
        return Icons.directions_car_rounded;

      default:
        return Icons.info_rounded;
    }
  }

  String formatStatus(String status) {
    return status
        .replaceAll("_", " ")
        .toLowerCase()
        .split(" ")
        .map(
          (word) => word.isEmpty
              ? ""
              : "${word[0].toUpperCase()}${word.substring(1)}",
        )
        .join(" ");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,

        title: const Text(
          "Trip History",
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: loadHistory,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: "Refresh",
          ),
        ],
      ),

      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Loading your trips...",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ],
              ),
            )
          : rides.isEmpty
          ? _buildEmptyState()
          : RefreshIndicator(
              onRefresh: loadHistory,
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
                itemCount: rides.length,
                itemBuilder: (context, index) {
                  final ride = rides[index];

                  final String status = ride["status"]?.toString() ?? "UNKNOWN";

                  final Color statusColor = getStatusColor(status);

                  final IconData statusIcon = getStatusIcon(status);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          // Header
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),

                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      statusIcon,
                                      size: 16,
                                      color: statusColor,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      formatStatus(status),
                                      style: TextStyle(
                                        color: statusColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              Text(
                                "₹${ride["estimatedFare"] ?? "0"}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          // Pickup
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Icon(
                                    Icons.radio_button_checked,
                                    size: 18,
                                    color: Colors.green.shade600,
                                  ),

                                  Container(
                                    width: 2,
                                    height: 28,
                                    color: Colors.grey.shade300,
                                  ),
                                ],
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "PICKUP",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.grey.shade500,
                                        letterSpacing: 0.8,
                                      ),
                                    ),

                                    const SizedBox(height: 3),

                                    Text(
                                      ride["pickupAddress"]?.toString() ??
                                          "Pickup location",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // Drop
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.location_on_rounded,
                                size: 20,
                                color: Colors.red.shade600,
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "DROP",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.grey.shade500,
                                        letterSpacing: 0.8,
                                      ),
                                    ),

                                    const SizedBox(height: 3),

                                    Text(
                                      ride["dropAddress"]?.toString() ??
                                          "Drop location",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Divider(height: 1, color: Colors.grey.shade200),

                          const SizedBox(height: 12),

                          // Date / Time
                          Row(
                            children: [
                              Icon(
                                Icons.schedule_rounded,
                                size: 17,
                                color: Colors.grey.shade600,
                              ),

                              const SizedBox(width: 7),

                              Expanded(
                                child: Text(
                                  ride["requestedAt"]?.toString() ??
                                      "Date unavailable",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ),

                              Icon(
                                Icons.receipt_long_outlined,
                                size: 17,
                                color: Colors.grey.shade600,
                              ),

                              const SizedBox(width: 5),

                              Text(
                                "Ride #${index + 1}",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return RefreshIndicator(
      onRefresh: loadHistory,

      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),

        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.25),

          Icon(Icons.route_outlined, size: 80, color: Colors.grey.shade300),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              "No trips yet",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),

          const SizedBox(height: 8),

          Center(
            child: Text(
              "Your completed rides will appear here.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ),

          const SizedBox(height: 20),

          Center(
            child: TextButton.icon(
              onPressed: loadHistory,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Refresh"),
            ),
          ),
        ],
      ),
    );
  }
}
