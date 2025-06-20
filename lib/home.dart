import 'package:avenotrust/features/home/home_screen.dart';
import 'package:avenotrust/features/services/services_screen.dart'; // Placeholder for ServicesScreen
import 'package:avenotrust/features/finance/finance_screen.dart'; // Placeholder for FinanceScreen
import 'package:avenotrust/features/cards/cards_screen.dart'; // Placeholder for CardsScreen
import 'package:avenotrust/features/profile/profile_screen.dart'; // Placeholder for MeScreen
import 'package:avenotrust/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  // List of screens to navigate between
  final List<Widget> _screens = [
    HomeScreen(),
    const ServicesScreen(),
    const FinanceScreen(),
    CardsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // Display the current screen
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: ColorUtils.PrimaryColor,
        unselectedItemColor: ColorUtils.Grey300,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Update the current index on tap
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_filled,
              size: 24.sp,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.widgets_outlined,
              size: 24.sp,
            ),
            label: 'Services',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.attach_money_rounded,
              size: 24.sp,
            ),
            label: 'Finance',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.credit_card,
              size: 24.sp,
            ),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.face_6_rounded,
              size: 24.sp,
            ),
            label: 'Me',
          ),
        ],
      ),
    );
  }
}
