import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:rideon_driver_app/services/shared_pref_service.dart';
import 'location_service.dart';

class RiderService {
  static const String baseUrl = "http://10.103.203.80:8080/api/v1";

  final locationService = LocationService();

  Future<Map<String, dynamic>?> getProfile() async {
    try {
      final token = await SharedPrefService.getToken();

      final response = await http.get(
        Uri.parse("$baseUrl/riders/me"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      print(response.body);
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<String?> getAvailability() async {
    final token = await SharedPrefService.getToken();

    final response = await http.get(
      Uri.parse("$baseUrl/riders/me/availability"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      print("Decoded Response: $data");
      print("Availability: ${data["data"]}");

      return data["data"];
    }

    return null;
  }

  Future<String?> goOnline() async {
    final token = await SharedPrefService.getToken();

    final response = await http.post(
      Uri.parse("$baseUrl/riders/me/online"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      print("Decoded Response: $data");
      print("Availability: ${data["data"]}");

      return data["data"];
    }

    return null;
  }

  Future<String?> goOffline() async {
    final token = await SharedPrefService.getToken();

    final response = await http.post(
      Uri.parse("$baseUrl/riders/me/offline"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Decoded Response: $data");
      print("Availability: ${data["data"]}");

      return data["data"];
    }
    return null;
  }

  Future<List<dynamic>?> getRideHistory() async {
    try {
      final token = await SharedPrefService.getToken();

      final response = await http.get(
        Uri.parse("$baseUrl/rides/riderHistory"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("History Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["data"];
      }

      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<dynamic>?> getRideRequests() async {
    try {
      final token = await SharedPrefService.getToken();
      print("Token before calling Profile API  : ${token}");
      final response = await http.get(
        Uri.parse("$baseUrl/rides/requests"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("Ride Requests Status: ${response.statusCode}");
      print("Ride Requests Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["data"];
      }

      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> updateLocation(
    double latitude,
    double longitude,
    double accuracy,
    double speed,
    double heading,
  ) async {
    final token = await SharedPrefService.getToken();

    final response = await http.put(
      Uri.parse("$baseUrl/riders/me/location"),

      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },

      body: jsonEncode({
        "latitude": latitude,

        "longitude": longitude,

        "accuracyMeters": accuracy,

        "speedKmh": speed,

        "headingDegrees": heading,
      }),
    );

    print(response.statusCode);

    print(response.body);

    return response.statusCode == 200;
  }

  Future<bool> acceptRide(String rideUuid) async {
    try {
      final token = await SharedPrefService.getToken();

      print("Accept Ride rideUuid: ${rideUuid}");
      final response = await http.post(
        Uri.parse("$baseUrl/rides/$rideUuid/accept"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("Accept Ride Status: ${response.statusCode}");
      print("Accept Ride Response: ${response.body}");

      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> rejectRide(String rideUuid) async {
    try {
      final token = await SharedPrefService.getToken();

      final response = await http.post(
        Uri.parse("$baseUrl/rides/$rideUuid/reject"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("Reject Ride Status: ${response.statusCode}");
      print("Reject Ride Response: ${response.body}");

      return response.statusCode == 200;
    } catch (e) {
      print("Reject Ride Error: $e");
      return false;
    }
  }

  Future<bool> arrivingRide(String rideUuid) async {
    try {
      final token = await SharedPrefService.getToken();

      final response = await http.post(
        Uri.parse("$baseUrl/rides/$rideUuid/arriving"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("Arriving Status: ${response.statusCode}");
      print("Arriving Response: ${response.body}");

      if (response.statusCode == 200) {
        return true;
      }

      return false;
    } catch (e) {
      print("Arriving Error: $e");
      return false;
    }
  }

  Future<bool> arrivedRide(String rideUuid) async {
    try {
      final token = await SharedPrefService.getToken();

      final response = await http.post(
        Uri.parse("$baseUrl/rides/$rideUuid/arrived"),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("Arrived Status: ${response.statusCode}");
      print("Arrived Response: ${response.body}");

      if (response.statusCode == 200) {
        return true;
      }

      return false;
    } catch (e) {
      print("Arrived Error: $e");
      return false;
    }
  }

  Future<bool> startRide(String rideUuid) async {
    final token = await SharedPrefService.getToken();

    final response = await http.post(
      Uri.parse("$baseUrl/rides/$rideUuid/start"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print(response.body);

    return response.statusCode == 200;
  }

  Future<bool> completeRide(String rideUuid) async {
    final token = await SharedPrefService.getToken();

    final response = await http.post(
      Uri.parse("$baseUrl/rides/$rideUuid/complete"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print(response.body);

    return response.statusCode == 200;
  }
}
