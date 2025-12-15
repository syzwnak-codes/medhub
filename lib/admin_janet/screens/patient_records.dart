import 'package:flutter/material.dart';

import 'PatientDetailScreen.dart';

class PatientRecordsScreen extends StatefulWidget {
  const PatientRecordsScreen({Key? key}) : super(key: key);

  @override
  _PatientRecordsScreenState createState() => _PatientRecordsScreenState();
}

class _PatientRecordsScreenState extends State<PatientRecordsScreen> {
  // List of patients
  final List<Map<String, String>> patients = [
    {
      'name': 'John Doe',
      'age': '32',
      'description': 'Chlamydia',
      'doctor': 'Dr. Smith',
      'appointment': 'Mon 10am-12pm'
    },
    {
      'name': 'Alice Johnson',
      'age': '40',
      'description': 'Diabetes',
      'doctor': 'Dr. Johnson',
      'appointment': 'Tue 2pm-4pm'
    },
    {
      'name': 'Jane Will',
      'age': '26',
      'description': 'Car accident',
      'doctor': 'None',
      'appointment': 'None'
    },
  ];

  // Function to update patient details
  void _updatePatient(int index, String newDoctor, String newAppointment) {
    setState(() {
      patients[index]['doctor'] = newDoctor;
      patients[index]['appointment'] = newAppointment;
    });
  }

  void _updateDoctorInPatients(int index, String newDoctor) {
    setState(() {
      patients[index]['doctor'] = newDoctor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient Records'),
      ),
      body: ListView.builder(
        itemCount: patients.length,
        itemBuilder: (ctx, index) {
          final patient = patients[index];
          return ListTile(
            title: Text(patient['name'] ?? 'Unnamed Patient'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Age: ${patient['age'] ?? 'Unknown'}'),
                Text('Description: ${patient['description'] ?? 'No Description'}'),
                Text('Doctor: ${patient['doctor'] ?? 'No Doctor Assigned'}'),
                Text('Appointment: ${patient['appointment'] ?? 'No Appointment'}'),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PatientDetailScreen(
                    name: patient['name'] ?? 'Unnamed Patient',
                    age: patient['age'] ?? 'Unknown',
                    description: patient['description'] ?? 'No Description',
                    doctor: patient['doctor'] ?? 'No Doctor Assigned',
                    appointment: patient['appointment'] ?? 'No Appointment',
                    onUpdate: (newDoctor, newAppointment) {
                      _updatePatient(index, newDoctor, newAppointment);
                    },
                    updateDoctorInPatients: (newDoctor) {
                      _updateDoctorInPatients(index, newDoctor);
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
