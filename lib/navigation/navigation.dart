import 'package:dncc2/penugasan_layout/penugasan_layout.dart';
import 'package:flutter/material.dart';

import '../ui/colors.dart';

// Contoh halaman (ganti dengan halaman kamu sendiri)
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text("Home Screen"));
}

class SearchScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text("Search Screen"));
}

class NotificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(child: Text("Notification Screen"));
}

class NavigationScreen extends StatefulWidget {
  @override
  _NavigationScreenState createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;

  // 🔹 Daftar halaman (3 halaman)
  final List<Widget> _pages = [
    PenugasanLayout(),
    SearchScreen(),
    NotificationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: textBrown,
        unselectedItemColor: buttonInActive,
        backgroundColor: background,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontFamily: 'Poppins',
          height: 1.2,
          letterSpacing: 0.5,
          fontWeight: FontWeight.w400,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontFamily: 'Poppins',
          height: 1.2,
          letterSpacing: 0.5,
          fontWeight: FontWeight.w400,
        ),

        // 🔹 Ganti icon dengan bawaan Flutter
        items: [
          BottomNavigationBarItem(
            icon: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              margin: EdgeInsets.only(bottom: _currentIndex == 0 ? 0 : 5),
              child: Icon(
                Icons.home_filled,
                color: _currentIndex == 0 ? textBrown : buttonInActive,
              ),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              margin: EdgeInsets.only(bottom: _currentIndex == 1 ? 0 : 5),
              child: Icon(
                Icons.search,
                color: _currentIndex == 1 ? textBrown : buttonInActive,
              ),
            ),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              margin: EdgeInsets.only(bottom: _currentIndex == 2 ? 0 : 5),
              child: Icon(
                Icons.notifications,
                color: _currentIndex == 2 ? textBrown : buttonInActive,
              ),
            ),
            label: "Notif",
          ),
        ],
      ),
    );
  }
}
