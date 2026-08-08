import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../services/auth_rider_service.dart';
import '../services/shared_pref_service.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String mobile;
  final String otp;

  const OTPVerificationScreen({
    super.key,
    required this.mobile,
    required this.otp,
  });

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final TextEditingController otpController = TextEditingController();
  final AuthService authService = AuthService();
  bool isLoading = false;
  final SharedPrefService sharedPrefService = SharedPrefService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OTP Verification"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 40),

            const Icon(Icons.lock_outline, size: 80, color: Colors.blue),

            const SizedBox(height: 20),

            Text(
              "OTP sent to ${widget.mobile}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,

              decoration: InputDecoration(
                labelText: "Enter OTP",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              "Testing OTP: ${widget.otp}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red,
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
                        final otp = otpController.text.trim();

                        if (otp.length != 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Enter valid OTP")),
                          );
                          return;
                        }

                        setState(() {
                          isLoading = true;
                        });

                        final token = await authService.verifyOtp(
                          widget.mobile,
                          otp,
                        );

                        setState(() {
                          isLoading = false;
                        });

                        if (!mounted) return;

                        if (token != null) {
                          await SharedPrefService.saveToken(token);
                          Navigator.pushReplacementNamed(context, "/main");
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Invalid OTP")),
                          );
                        }
                      },

                child: const Text("Verify OTP", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
