import 'package:flutter/material.dart';
import 'package:meals_app/doctor_syaz/screens/doctor_dashboard.dart';
import 'package:meals_app/doctor_syaz/screens/records.dart';
import 'package:meals_app/doctor_syaz/screens/messages.dart';
import 'package:meals_app/doctor_syaz/widgets/messages_list.dart';
import 'package:meals_app/doctor_syaz/screens/logout.dart';

class TabsScreen extends StatefulWidget {
  final String email; // Accept email as a parameter

  const TabsScreen({super.key, required this.email});

  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 1;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activePage = DoctorDashboardScreen(email: widget.email);
    String activePageTitle = 'Dashboard';
    switch (_selectedPageIndex) {
      case 0:
        activePage = const LogoutScreen(); // Use the LogoutScreen
        activePageTitle = 'Logout';
        break;
      case 1:
        activePage = DoctorDashboardScreen(email: widget.email); // Pass the email
        activePageTitle = 'Dashboard';
        break;
      case 2:
        activePage = RecordScreen(email: widget.email);
        activePageTitle = 'Record';
        break;
      case 3:
        activePage = MessagesScreen(email: widget.email);
        activePageTitle = 'Messages';
        break;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
        backgroundColor: const Color.fromARGB(3000, 62, 80, 105), // Set the background color for the AppBar
        foregroundColor: Colors.white,
      ),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _selectPage,
        selectedItemColor: Colors.black, // Set selected item color to black
        unselectedItemColor: Colors.black54, // Set unselected item color to a lighter black
        backgroundColor: const Color.fromARGB(1000, 62, 80, 105), // Set the background color for the BottomNavigationBar
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.exit_to_app),
            label: 'Logout', // Change the label to Logout
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard', // Change the label to Dashboard
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Records', // Change the label to Records
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Messages', // Change the label to Messaages
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(3000, 62, 80, 105),
    );
  }
}
