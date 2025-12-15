import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final CollectionReference doctorsCollection =
      FirebaseFirestore.instance.collection('doctors');

  Future<DocumentSnapshot> getDoctorProfile(String doctorId) async {
    return await doctorsCollection.doc(doctorId).get();
  }
}
