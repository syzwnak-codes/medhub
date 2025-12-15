import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:meals_app/doctor_syaz/screens/chat_room.dart';

class MessagesScreen extends StatefulWidget {
  final String email;

  const MessagesScreen({Key? key, required this.email}) : super(key: key);

  @override
  _MessagesScreenState createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  TextEditingController _searchController = TextEditingController();
  Map<String, dynamic>? doctorData;
  List<Map<String, dynamic>>? patients;
  List<Map<String, dynamic>>? filteredPatients;

  @override
  void initState() {
    super.initState();
    _getDoctorData();
    _getPatientList();
    _searchController.addListener(_filterPatients);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterPatients);
    _searchController.dispose();
    super.dispose();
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
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Search by Patient ID or Name',
                labelStyle: TextStyle(color: Colors.white),
                hintText: 'Enter search term',
                hintStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
                suffixIcon: Icon(Icons.search, color: Colors.white),
              ),
            ),
          ),
          Expanded(
            child: filteredPatients != null
                ? ListView.builder(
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
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Name: $patientName',
                                style: TextStyle(fontSize: 14.0),
                              ),
                            ],
                          ),
                          onTap: () {
                            // Navigate to the chat screen with the selected patient
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChatScreen(
                                  patientId: patientId,
                                  patientName: patientName,
                                  doctorEmail: widget.email,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  )
                : Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(3000, 62, 80, 105),
    );
  }
}

class Messages {
  final String patientId;
  final String patientName;

  Messages({
    required this.patientId,
    required this.patientName,
  });
}
