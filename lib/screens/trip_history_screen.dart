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

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return ListView.builder(
      itemCount: rides.length,
      itemBuilder: (context, index) {
        final ride = rides[index];

        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            title: Text(
              "${ride["pickupAddress"]} → ${ride["dropAddress"]}",
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("₹${ride["estimatedFare"]}"),
                Text(ride["requestedAt"]),
                Text(ride["status"]),
              ],
            ),
          ),
        );
      },
    );
  }
}