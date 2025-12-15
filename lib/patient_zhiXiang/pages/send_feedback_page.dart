import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SendFeedbackPage extends StatefulWidget {
  const SendFeedbackPage({Key? key}) : super(key: key);

  @override
  _SendFeedbackPageState createState() => _SendFeedbackPageState();
}

class _SendFeedbackPageState extends State<SendFeedbackPage> {
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _patientName = '';
  String _feedbackText = '';
  String _satisfactionLevel = 'Satisfied'; // Default satisfaction level
  String _suggestions = '';
  String _issuesEncountered = '';

  // Function to handle form submission
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Save the data to Firestore
      await FirebaseFirestore.instance.collection('feedback').add({
        'patientName': _patientName,
        'feedbackText': _feedbackText,
        'satisfactionLevel': _satisfactionLevel,
        'suggestions': _suggestions,
        'issuesEncountered': _issuesEncountered,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Show a success message or navigate to another page
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Feedback Submitted Successfully')),
      );

      // Optionally clear the form or navigate to another page
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Send Feedback')),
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
                decoration: const InputDecoration(labelText: 'Feedback'),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your feedback';
                  }
                  return null;
                },
                onSaved: (value) {
                  _feedbackText = value!;
                },
              ),
              DropdownButtonFormField<String>(
                value: _satisfactionLevel,
                decoration: const InputDecoration(labelText: 'Satisfaction Level'),
                items: ['Very Satisfied', 'Satisfied', 'Neutral', 'Dissatisfied', 'Very Dissatisfied']
                    .map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _satisfactionLevel = newValue!;
                  });
                },
                onSaved: (value) {
                  _satisfactionLevel = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Suggestions for Improvement'),
                maxLines: 3,
                onSaved: (value) {
                  _suggestions = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Issues Encountered'),
                maxLines: 3,
                onSaved: (value) {
                  _issuesEncountered = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit Feedback'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
