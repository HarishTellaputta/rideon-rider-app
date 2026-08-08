import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'trip_history_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    TripHistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BottomNavigationBar(
              currentIndex: currentIndex,

              onTap: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              backgroundColor: Colors.white,
              elevation: 0,

              type: BottomNavigationBarType.fixed,

              selectedItemColor: Colors.blue.shade700,
              unselectedItemColor: Colors.grey.shade500,

              selectedFontSize: 12,
              unselectedFontSize: 12,

              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),

              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
              ),

              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_outlined, size: 25),
                  activeIcon: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.home_rounded,
                      size: 25,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  label: "Home",
                ),

                BottomNavigationBarItem(
                  icon: const Icon(Icons.history_outlined, size: 25),
                  activeIcon: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.history_rounded,
                      size: 25,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  label: "Trips",
                ),

                BottomNavigationBarItem(
                  icon: const Icon(Icons.person_outline_rounded, size: 25),
                  activeIcon: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 25,
                      color: Colors.blue.shade700,
                    ),
                  ),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
