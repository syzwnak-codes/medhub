// lib/screens/tabs_screen.dart

import 'package:flutter/material.dart';
import 'package:meals_app/admin_janet/screens/dashboard.dart'; // Updated import
import 'package:meals_app/admin_janet/screens/patient_feedback.dart';
import 'package:meals_app/admin_janet/screens/patient_records.dart';
import 'package:meals_app/admin_janet/screens/doctor_schedule.dart';


class AdminTabsScreen extends StatefulWidget {
  const AdminTabsScreen({super.key});

  @override
  State<AdminTabsScreen> createState() {
    return _AdminTabsScreenState();
  }
}

class _AdminTabsScreenState extends State<AdminTabsScreen> {
  int _selectedPageIndex = 2;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activePage = const DashboardScreen(); // Updated to DashboardScreen


    switch (_selectedPageIndex) {
      case 0:
        activePage = const PatientFeedbackScreen();
        
        break;
      case 1:
        activePage = const PatientRecordsScreen();
        
        break;
      case 2:
        activePage = const DashboardScreen();
        
        break;
      case 3:
        activePage = const DoctorScheduleScreen(doctor: {},);
        
        break;


    }

    return Scaffold(
      
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        selectedItemColor: Colors.black, // Color of selected icon
        unselectedItemColor: Colors.black, // Color of unselected icons
        backgroundColor: Colors.blue,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.feedback),
            label: 'Feedback',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Records',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Schedule',
          ),
        ],
      ),
    );
  }
}
