import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'prescription.dart'; // Import the PrescriptionScreen

class RecordScreen extends StatefulWidget {
  final String email;

  const RecordScreen({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  _RecordScreenState createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  TextEditingController _searchController = TextEditingController();
  Map<String, dynamic>? doctorData;
  List<Map<String, dynamic>>? filteredPatients;
  List<Map<String, dynamic>>? patients;

  @override
  void initState() {
    super.initState();
    _getDoctorData();
    _getPatientList();
    _searchController.addListener(_filterPatients);
  }

  Future<void> _getDoctorData() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('MedhubUser')
          .where('email', isEqualTo: widget.email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        setState(() {
          doctorData = querySnapshot.docs.first.data() as Map<String, dynamic>?;
        });
      } else {
        print('No doctor found with the given email');
      }
    } catch (e) {
      print('Error getting doctor data: $e');
    }
  }

  Future<void> _getPatientList() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('MedhubUser')
          .where('role', isEqualTo: 'patient')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        setState(() {
          patients = querySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
          filteredPatients = patients;
        });
      } else {
        print('No patients found');
        setState(() {
          patients = [];
          filteredPatients = [];
        });
      }
    } catch (e) {
      print('Error getting patients: $e');
      setState(() {
        patients = null;
        filteredPatients = null;
      });
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterPatients);
    _searchController.dispose();
    super.dispose();
  }

  void _filterPatients() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredPatients = patients?.where((patient) {
        return patient['id'].toLowerCase().contains(query) ||
               patient['name'].toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _searchController,
            style: TextStyle(color: Colors.white), // Set text color to white
            decoration: InputDecoration(
              labelText: 'Search by Patient ID or Name',
              labelStyle: TextStyle(color: Colors.white), // Set label text color to white
              hintText: 'Enter search term',
              hintStyle: TextStyle(color: Colors.white70), // Set hint text color to white70
              border: OutlineInputBorder(),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white), // Set border color to white
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white), // Set focused border color to white
              ),
              suffixIcon: Icon(Icons.search, color: Colors.white), // Set icon color to white
            ),
          ),
        ),
        Expanded(
          child: filteredPatients == null
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: filteredPatients!.length,
                  itemBuilder: (context, index) {
                    String patientId = filteredPatients![index]['id'];
                    String patientName = filteredPatients![index]['name'];

                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: ListTile(
                        title: Text(
                          'Patient ID: $patientId',
                          style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Name: $patientName',
                          style: TextStyle(fontSize: 14.0),
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PrescriptionScreen(
                                  patientId: patientId,
                                  patientName: patientName,
                                  doctorEmail: widget.email,
                                ),
                              ),
                            );
                          },
                          child: Text('View Medical\nRecord'),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
