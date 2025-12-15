import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DoctorDashboardScreen extends StatefulWidget {
  final String email;

  const DoctorDashboardScreen({Key? key, required this.email}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DoctorDashboardScreen> {
  DateTime _selectedDate = DateTime.now();
  Map<String, dynamic>? doctorData;
  List<Map<String, dynamic>>? schedule;

  @override
  void initState() {
    super.initState();
    _getDoctorData();
    _getDoctorSchedule(_selectedDate);
  }

  void _selectPreviousDate() {
    setState(() {
      _selectedDate = _selectedDate.subtract(Duration(days: 1));
    });
    _getDoctorSchedule(_selectedDate);
  }

  void _selectNextDate() {
    setState(() {
      _selectedDate = _selectedDate.add(Duration(days: 1));
    });
    _getDoctorSchedule(_selectedDate);
  }

  Future<void> _getDoctorData() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('MedhubUser')
          .where('email', isEqualTo: widget.email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        setState(() {
          doctorData = querySnapshot.docs.first.data() as Map<String, dynamic>?;
        });
      } else {
        print('No doctor found with the given email');
      }
    } catch (e) {
      print('Error getting doctor data: $e');
    }
  }

  Future<void> _getDoctorSchedule(DateTime selectedDate) async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('consultations')
          .where('doctorId', isEqualTo: doctorData?['id'])
          .where('date', isEqualTo: DateFormat('yyyy-MM-dd').format(selectedDate))
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        setState(() {
          schedule = querySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
        });
      } else {
        print('No schedule found for the selected date');
        setState(() {
          schedule = [];
        });
      }
    } catch (e) {
      print('Error getting schedule: $e');
      setState(() {
        schedule = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Upper part: Doctor's profile information
          Container(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: doctorData != null && doctorData!['profilePicUrl'] != null
                      ? NetworkImage(doctorData!['profilePicUrl'])
                      : AssetImage('assets/placeholder.png') as ImageProvider<Object>,
                ),
                const SizedBox(height: 8),
                Text(
                  doctorData?['name'] ?? 'Loading...',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  doctorData?['specialism'] ?? 'Loading...',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          // Date navigation
          Container(
            padding: const EdgeInsets.all(8.0),
            color: const Color.fromARGB(1000, 147, 200, 209),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: _selectPreviousDate,
                ),
                Text(
                  DateFormat.yMMMMd().format(_selectedDate), // Display the current date
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _selectNextDate,
                ),
              ],
            ),
          ),
          // Schedule list
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8.0),
              color: Colors.white,
              child: schedule != null
                  ? schedule!.isEmpty
                      ? Center(
                          child: Text('No appointments for this day'),
                        )
                      : ListView.builder(
                          itemCount: schedule!.length,
                          itemBuilder: (ctx, index) {
                            String time = schedule![index]['time'];
                            String patientId = schedule![index]['patientId'];

                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: ListTile(
                                title: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      time,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                    const SizedBox(width: 16),
                                    Text(
                                      'Patient ID: $patientId',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        )
                  : Center(
                      child: CircularProgressIndicator(),
                    ),
            ),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(1000, 62, 80, 105),
    );
  }
}
