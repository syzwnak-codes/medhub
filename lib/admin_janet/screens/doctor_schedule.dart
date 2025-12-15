import 'package:flutter/material.dart';

import 'doctor_detail_screen.dart';

class DoctorScheduleScreen extends StatefulWidget {
  const DoctorScheduleScreen({Key? key, required Map doctor}) : super(key: key);

  @override
  _DoctorScheduleScreenState createState() => _DoctorScheduleScreenState();
}

class _DoctorScheduleScreenState extends State<DoctorScheduleScreen> {
  // List of doctors with their schedules
  final List<Map<String, String>> doctors = [
    {
      'name': 'Dr. Smith',
      'patient': 'John Doe',
      'slots': 'Mon 10am-12pm',
    },
    {
      'name': 'Dr. Johnson',
      'patient': 'Alice Johnson',
      'slots': 'Tue 2pm-4pm',
    },
    {
      'name': 'Dr. Brown',
      'patient': 'None',
      'slots': 'None',
    },
  ];

  // Function to update doctor's schedule
  void _updateDoctorSchedule(int index, String newPatient, String newSlots) {
    setState(() {
      doctors[index]['patient'] = newPatient;
      doctors[index]['slots'] = newSlots;
    });
  }

  void _updatePatientInDoctors(int index, String newPatient) {
    setState(() {
      doctors[index]['patient'] = newPatient;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Schedule'),
      ),
      body: ListView.builder(
        itemCount: doctors.length,
        itemBuilder: (ctx, index) {
          final doctor = doctors[index];
          return ListTile(
            title: Text(doctor['name'] ?? 'Unnamed Doctor'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Assigned Patient: ${doctor['patient'] ?? 'None'}'),
                Text('Appointment Slots: ${doctor['slots'] ?? 'None'}'),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DoctorDetailScreen(
                    doctorName: doctor['name'] ?? 'Unnamed Doctor',
                    currentPatient: doctor['patient'] ?? '',
                    currentSlots: doctor['slots'] ?? '',
                    onUpdate: (newPatient, newSlots) {
                      _updateDoctorSchedule(index, newPatient, newSlots);
                    },
                    updatePatientInDoctors: (newPatient) {
                      _updatePatientInDoctors(index, newPatient);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
