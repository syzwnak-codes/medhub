import 'package:flutter/material.dart';
import '../models/model.dart';
import '../services/firebase_service.dart';

class ConsultationSchedulePage extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();

  ConsultationSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consultation Schedule')),
      body: StreamBuilder<List<Appointment>>(
        stream: _firebaseService.getAppointments(),
        builder: (context, snapshot) {
          debugPrint("StreamBuilder state: ${snapshot.connectionState}");
          if (snapshot.hasError) {
            debugPrint('Error: ${snapshot.error}');
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final appointments = snapshot.data ?? [];
          if (appointments.isEmpty) {
            debugPrint('No appointments found');
            return const Center(child: Text('No appointments found'));
          }

          debugPrint("Appointments found: ${appointments.length}");
          return ListView.builder(
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final appointment = appointments[index];
              return ListTile(
                title: Text(appointment.doctorName),
                subtitle: Text('Time: ${appointment.appointmentTime}'),
                trailing: Text(appointment.instructions),
              );
            },
          );
        },
      ),
    );
  }
}
