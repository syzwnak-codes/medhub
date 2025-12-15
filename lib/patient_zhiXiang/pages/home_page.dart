import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MedHub Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              //logout logic
              Navigator.of(context).pushReplacementNamed('/login'); 
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/schedule'),
              child: const Text('View Consultation Schedule'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/request'),
              child: const Text('Request Consultation'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/questionnaire'),
              child: const Text('Answer Preliminary Questionnaire'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/prescriptions'),
              child: const Text('View Prescription Notes'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/feedback'),
              child: const Text('Send Feedback'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/selfdiagnosis'),
              child: const Text('Read Offline Self-Diagnosis Guidelines'),
            ),
          ],
        ),
      ),
    );
  }
}
