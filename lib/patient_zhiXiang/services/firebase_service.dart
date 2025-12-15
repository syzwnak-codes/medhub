import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Appointment>> getAppointments() {
    debugPrint("Fetching appointments from Firestore...");
    return _firestore.collection('appointments').snapshots().map((snapshot) {
      debugPrint("Snapshot received: ${snapshot.docs.length} documents");
      return snapshot.docs.map((doc) {
        debugPrint("Document data: ${doc.data()}");
        return Appointment(
          doctorName: doc['doctorName'],
          appointmentTime: (doc['appointmentTime'] as Timestamp).toDate(),
          instructions: doc['instructions'],
        );
      }).toList();
    });
  }
}
