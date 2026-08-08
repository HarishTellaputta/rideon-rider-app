import 'package:flutter/material.dart';
import '../services/rider_service.dart';

class ReachedPickupScreen extends StatefulWidget {
  const ReachedPickupScreen({super.key});

  @override
  State<ReachedPickupScreen> createState() => _ReachedPickupScreenState();
}

class _ReachedPickupScreenState extends State<ReachedPickupScreen> {
  Map<String, dynamic>? ride;

  final TextEditingController otpController = TextEditingController();

  final RiderService riderService = RiderService();

  bool isStartingRide = false;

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
        const SnackBar(content: Text("Please enter passenger OTP")),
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
      final success = await riderService.startRide(rideUuid);

      if (!mounted) return;

      if (success) {
        print("Ride Started Successfully");

        Navigator.pushNamed(context, "/rideStarted", arguments: ride);
      } else {
        print("Failed to start ride");

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Failed to start ride")));
      }
    } catch (e) {
      print("Start Ride Error: $e");

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Something went wrong")));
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
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pickupAddress =
        ride!["pickupAddress"]?.toString() ?? "Pickup Location";

    final dropAddress = ride!["dropAddress"]?.toString() ?? "Drop Location";

    final fare = ride!["estimatedFare"]?.toString() ?? "0";

    final distance = ride!["estimatedDistanceKm"]?.toString() ?? "0";

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,

        title: const Text(
          "Reached Pickup",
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
              // ARRIVED STATUS
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.green.shade600,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.18),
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

                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        Icons.location_on_rounded,
                        size: 38,
                        color: Colors.green.shade600,
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      "You've Arrived!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Please meet the passenger and verify the OTP.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.88),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------
              // RIDE SUMMARY
              // ------------------------------------------------
              const Text(
                "Ride Details",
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
                      iconColor: Colors.green.shade600,
                      label: "PICKUP",
                      address: pickupAddress,
                      showLine: true,
                    ),

                    _buildLocation(
                      icon: Icons.location_on_rounded,
                      iconColor: Colors.red.shade600,
                      label: "DROP",
                      address: dropAddress,
                      showLine: false,
                    ),

                    const SizedBox(height: 10),

                    Divider(color: Colors.grey.shade200),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: _buildInfo(
                            icon: Icons.currency_rupee_rounded,
                            title: "FARE",
                            value: "₹$fare",
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 35,
                          color: Colors.grey.shade300,
                        ),

                        Expanded(
                          child: _buildInfo(
                            icon: Icons.route_rounded,
                            title: "DISTANCE",
                            value: "$distance km",
                          ),
                        ),
                      ],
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
                        color: Colors.blue.shade700,
                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Passenger",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "Your passenger is waiting",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 45,
                      height: 45,

                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        shape: BoxShape.circle,
                      ),

                      child: IconButton(
                        onPressed: () {
                          // Call functionality later
                        },

                        icon: Icon(
                          Icons.call_rounded,
                          color: Colors.green.shade700,
                          size: 21,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ------------------------------------------------
              // OTP
              // ------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.orange.shade200),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,

                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            shape: BoxShape.circle,
                          ),

                          child: Icon(
                            Icons.lock_outline_rounded,
                            color: Colors.orange.shade800,
                          ),
                        ),

                        const SizedBox(width: 10),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Passenger OTP",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),

                              SizedBox(height: 3),

                              Text(
                                "Ask the passenger for the 6-digit OTP",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 8,
                      ),

                      decoration: InputDecoration(
                        counterText: "",
                        hintText: "• • • • • •",
                        hintStyle: TextStyle(
                          color: Colors.grey.shade400,
                          letterSpacing: 5,
                        ),

                        filled: true,
                        fillColor: Colors.white,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.orange.shade200),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: Colors.orange.shade700,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ------------------------------------------------
              // START RIDE
              // ------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 56,

                child: ElevatedButton(
                  onPressed: isStartingRide ? null : startRide,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    disabledBackgroundColor: Colors.blue.shade300,
                    foregroundColor: Colors.white,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  child: isStartingRide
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
                            Icon(Icons.play_arrow_rounded, size: 24),
                            SizedBox(width: 8),
                            Text(
                              "Start Ride",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 12),

              Center(
                child: Text(
                  "Verify the OTP before starting the ride",
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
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
                Container(width: 2, height: 30, color: Colors.grey.shade300),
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfo({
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
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade500,
            letterSpacing: 0.6,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}
