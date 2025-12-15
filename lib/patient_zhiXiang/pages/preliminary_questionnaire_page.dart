import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PreliminaryQuestionnairePage extends StatefulWidget {
  const PreliminaryQuestionnairePage({Key? key}) : super(key: key);

  @override
  _PreliminaryQuestionnairePageState createState() => _PreliminaryQuestionnairePageState();
}

class _PreliminaryQuestionnairePageState extends State<PreliminaryQuestionnairePage> {
  final _formKey = GlobalKey<FormState>();

  // Form fields
  String _symptoms = '';
  String _medicalHistory = '';
  String _concerns = '';

  // Function to handle form submission
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Save the data to Firestore
      await FirebaseFirestore.instance.collection('preliminary_questions').add({
        'symptoms': _symptoms,
        'medicalHistory': _medicalHistory,
        'concerns': _concerns,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Show a success message or navigate to another page
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Questionnaire Submitted Successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preliminary Questionnaire')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Symptoms'),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your symptoms';
                  }
                  return null;
                },
                onSaved: (value) {
                  _symptoms = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Medical History'),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your medical history';
                  }
                  return null;
                },
                onSaved: (value) {
                  _medicalHistory = value!;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Concerns'),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your concerns';
                  }
                  return null;
                },
                onSaved: (value) {
                  _concerns = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
