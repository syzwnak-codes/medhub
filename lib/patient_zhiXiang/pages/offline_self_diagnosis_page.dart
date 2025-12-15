import 'package:flutter/material.dart';
import '../models/model.dart';


class OfflineSelfDiagnosisPage extends StatelessWidget {
  final List<SelfDiagnosisGuideline> guidelines = [
    SelfDiagnosisGuideline(condition: 'Flu', advice: 'Rest and stay hydrated'),
  ];

  OfflineSelfDiagnosisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Self-Diagnosis Guidelines')),
      body: ListView.builder(
        itemCount: guidelines.length,
        itemBuilder: (context, index) {
          final guideline = guidelines[index];
          return ListTile(
            title: Text(guideline.condition),
            subtitle: Text(guideline.advice),
          );
        },
      ),
    );
  }
}
