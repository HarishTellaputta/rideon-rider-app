import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "http://10.103.203.80:8080/api/v1";

  Future<Map<String, dynamic>?> sendOtp(String mobileNumber) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/send-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"mobileNumber": mobileNumber}),
      );

      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Response: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      debugPrint("Send OTP Error: ${response.body}");
      return null;
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  Future<String?> verifyOtp(String mobileNumber, String otp) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/verify-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"mobileNumber": mobileNumber, "otp": otp}),
      );

      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Response: ${response.body}");
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["data"]; // JWT Token
      }

      debugPrint("Verify OTP Error: ${response.body}");
      return null;
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }
}
