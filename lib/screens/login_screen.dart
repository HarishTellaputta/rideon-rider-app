import 'package:flutter/material.dart';
import 'otp_screen.dart';
import '../services/auth_rider_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  final AuthService authRiderService = AuthService();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Captain's Login"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 50),

            const Icon(Icons.delivery_dining, size: 100, color: Colors.blue),

            const SizedBox(height: 30),

            const Text(
              "Welcome",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,

              decoration: InputDecoration(
                labelText: "Mobile Number",
                prefixIcon: const Icon(Icons.phone),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        final mobile = phoneController.text.trim();

                        if (mobile.length != 10) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please enter a valid 10-digit mobile number",
                              ),
                            ),
                          );
                          return;
                        }

                        setState(() {
                          isLoading = true;
                        });

                        final response = await authRiderService.sendOtp(mobile);

                        setState(() {
                          isLoading = false;
                        });

                        if (!mounted) return;

                        if (response != null && response["success"] == true) {
                           final otp = response["data"]["otp"];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  OTPVerificationScreen(mobile: mobile, otp: otp),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Failed to send OTP")),
                          );
                        }
                      },

                child: const Text("Send OTP", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
