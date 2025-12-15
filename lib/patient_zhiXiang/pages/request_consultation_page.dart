import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RequestConsultationPage extends StatefulWidget {
  const RequestConsultationPage({Key? key}) : super(key: key);

  @override
  _RequestConsultationPageState createState() => _RequestConsultationPageState();
}

class _RequestConsultationPageState extends State<RequestConsultationPage> {
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _patientName = '';
  String _patientEmail = '';
  String _doctorName = '';
  String _preferredDate = '';
  String _preferredTime = '';
  String _consultationReason = '';

  // Function to handle form submission
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Save the data to Firestore
      await FirebaseFirestore.instance.collection('consultation_requests').add({
        'patientName': _patientName,
        'patientEmail': _patientEmail,
        'doctorName': _doctorName,
        'preferredDate': _preferredDate,
        'preferredTime': _preferredTime,
        'consultationReason': _consultationReason,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Show a success message or navigate to another page
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Consultation Request Submitted Successfully')),
      );

      // Optionally clear the form or navigate to another page
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Consultation')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Patient Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
                onSaved: (value) {
                  _patientName = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Patient Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  return null;
                },
                onSaved: (value) {
                  _patientEmail = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Preferred Doctor Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter preferred doctor\'s name';
                  }
                  return null;
                },
                onSaved: (value) {
                  _doctorName = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Preferred Date'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter preferred date';
                  }
                  return null;
                },
                onSaved: (value) {
                  _preferredDate = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Preferred Time'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter preferred time';
                  }
                  return null;
                },
                onSaved: (value) {
                  _preferredTime = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Reason for Consultation'),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the reason for consultation';
                  }
                  return null;
                },
                onSaved: (value) {
                  _consultationReason = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit Request'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
