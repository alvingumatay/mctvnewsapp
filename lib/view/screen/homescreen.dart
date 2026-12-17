// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
// import 'package:mctvnewsapp/data/model/localnewsmodel.dart';
import 'package:mctvnewsapp/view/screen/business.dart';
import 'package:mctvnewsapp/view/screen/homepage.dart';
import 'package:mctvnewsapp/view/screen/localnews.dart';
import 'package:mctvnewsapp/view/screen/policebeat.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Track the currently selected tab index
  int _selectedIndex = 0;

  // 2. Define the screens/widgets for each tab
  final List<Widget> _pages = [
    HomePage(),
    PoliceBeat(),
    LocalNews(),
    Business()
  ];

  // 3. Update the state when a tab is tapped
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 23, 13, 165),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color.fromARGB(255, 23, 13, 165),
        selectedItemColor: Colors.white,
        unselectedItemColor: Color.fromARGB(255, 233, 228, 228),
        selectedLabelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'PoliceBeat',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'LocalNews',
          ),
          BottomNavigationBarItem(
            icon: SizedBox.shrink(),
            label: 'Business',
          ),
        ],
      ),
    );
  }
}
