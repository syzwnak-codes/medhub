import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PrescriptionScreen extends StatefulWidget {
  final String patientId;
  final String patientName;
  final String doctorEmail;

  const PrescriptionScreen({
    Key? key,
    required this.patientId,
    required this.patientName,
    required this.doctorEmail,
  }) : super(key: key);

  @override
  _PrescriptionScreenState createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  List<Map<String, dynamic>> _prescriptions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchMedicalRecords();
  }

  Future<void> _fetchMedicalRecords() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('MedicalRecords')
          .where('patientId', isEqualTo: widget.patientId)
          .orderBy('date', descending: true)
          .get();

      setState(() {
        _prescriptions = querySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching medical records: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Medical Records of ${widget.patientName}'),
        backgroundColor: const Color.fromARGB(255, 62, 80, 105),
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patient ID: ${widget.patientId}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Patient Name: ${widget.patientName}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Prescriptions:',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _prescriptions.length,
                      itemBuilder: (context, index) {
                        var record = _prescriptions[index];
                        var prescription = record['prescription'];
                        var date = (record['date'] as Timestamp).toDate();
                        return ListTile(
                          title: Text(prescription),
                          subtitle: Text('Date: ${date.toLocal()}'),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
