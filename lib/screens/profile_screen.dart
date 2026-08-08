import 'package:flutter/material.dart';

import '../services/rider_service.dart';
import '../services/shared_pref_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final RiderService riderService = RiderService();

  String name = "";
  String mobile = "";
  int totalRides = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    setState(() {
      isLoading = true;
    });

    final response = await riderService.getProfile();

    if (!mounted) return;

    if (response != null && response["data"] != null) {
      final data = response["data"];

      setState(() {
        name = "${data["firstName"] ?? ""} ${data["lastName"] ?? ""}".trim();

        mobile = data["mobileNumber"]?.toString() ?? "";

        totalRides = data["totalRides"] ?? 0;

        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> logout() async {
    await SharedPrefService.logout();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, "/login", (route) => false);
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
          "My Profile",
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: loadProfile,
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
                    "Loading profile...",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: loadProfile,

              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),

                child: Column(
                  children: [
                    // Profile Header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade700, Colors.blue.shade500],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.20),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          // Avatar
                          Container(
                            width: 92,
                            height: 92,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.8),
                                width: 4,
                              ),
                            ),

                            child: Icon(
                              Icons.person_rounded,
                              size: 52,
                              color: Colors.blue.shade700,
                            ),
                          ),

                          const SizedBox(height: 15),

                          // Name
                          Text(
                            name.isEmpty ? "Captain" : name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 7),

                          // Mobile
                          Text(
                            mobile.isEmpty
                                ? "Mobile number unavailable"
                                : "+91 $mobile",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.85),
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Active Status
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 7,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.16),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.25),
                              ),
                            ),

                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 9,
                                  color: Colors.greenAccent,
                                ),
                                SizedBox(width: 7),
                                Text(
                                  "RideOn Captain",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Statistics
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.route_rounded,
                            title: "Total Rides",
                            value: totalRides.toString(),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.star_rounded,
                            title: "Rating",
                            value: "—",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Account Section
                    _buildSectionTitle("Account"),

                    const SizedBox(height: 8),

                    _buildMenuTile(
                      icon: Icons.phone_outlined,
                      title: "Mobile Number",
                      subtitle: mobile.isEmpty
                          ? "Not available"
                          : "+91 $mobile",
                    ),

                    _buildMenuTile(
                      icon: Icons.directions_car_outlined,
                      title: "Captain Account",
                      subtitle: "RideOn Driver",
                    ),

                    const SizedBox(height: 18),

                    // Logout Section
                    _buildSectionTitle("Account Actions"),

                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 5,
                        ),

                        leading: Container(
                          width: 42,
                          height: 42,

                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Icon(
                            Icons.logout_rounded,
                            color: Colors.red.shade600,
                          ),
                        ),

                        title: Text(
                          "Logout",
                          style: TextStyle(
                            color: Colors.red.shade600,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        subtitle: const Text("Sign out from this device"),

                        trailing: Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.grey.shade500,
                        ),

                        onTap: () {
                          _showLogoutDialog();
                        },
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      "RideOn Captain • v1.0.0",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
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
          Container(
            width: 44,
            height: 44,

            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: Colors.blue.shade700, size: 23),
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

        leading: Container(
          width: 42,
          height: 42,

          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
          ),

          child: Icon(icon, color: Colors.blue.shade700),
        ),

        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),

        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            "Logout?",
            style: TextStyle(fontWeight: FontWeight.w800),
          ),

          content: const Text(
            "Are you sure you want to logout from your Captain account?",
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await logout();
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
              ),

              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }
}
