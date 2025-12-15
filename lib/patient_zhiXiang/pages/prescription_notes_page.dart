// pages/prescription_notes_page.dart
import 'package:flutter/material.dart';
import '../models/model.dart';

class PrescriptionNotesPage extends StatelessWidget {
  final List<Prescription> prescriptions = [
    Prescription(medicationName: 'Medicine A', dosage: '2 pills', usageInstructions: 'After meals'),
  ];

  PrescriptionNotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prescription Notes')),
      body: ListView.builder(
        itemCount: prescriptions.length,
        itemBuilder: (context, index) {
          final prescription = prescriptions[index];
          return ListTile(
            title: Text(prescription.medicationName),
            subtitle: Text('Dosage: ${prescription.dosage}'),
            trailing: Text(prescription.usageInstructions),
          );
        },
      ),
    );
  }
}
