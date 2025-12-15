import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart'; 
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/login.dart';
import 'package:meals_app/patient_zhiXiang/pages/consultation_schedule_page.dart';
import 'package:meals_app/patient_zhiXiang/pages/offline_self_diagnosis_page.dart';
import 'package:meals_app/patient_zhiXiang/pages/preliminary_questionnaire_page.dart';
import 'package:meals_app/patient_zhiXiang/pages/prescription_notes_page.dart';
import 'package:meals_app/patient_zhiXiang/pages/request_consultation_page.dart';
import 'package:meals_app/patient_zhiXiang/pages/send_feedback_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          //brightness: Brightness.dark,
          seedColor: const Color.fromARGB(255, 62, 80, 105),
        ),
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home:  LoginPage(), // Use TabsScreen as the home @ LoginPage
      routes: {
        '/login': (ctx) => LoginPage(), // Define the login screen route
        '/schedule': (context) => ConsultationSchedulePage(), 
        '/request': (context) => RequestConsultationPage(),
        '/questionnaire': (context) => PreliminaryQuestionnairePage(),
        '/prescriptions': (context) => PrescriptionNotesPage(),
        '/feedback': (context) => SendFeedbackPage(),
        '/selfdiagnosis': (context) => OfflineSelfDiagnosisPage(),
      }
    );
  }
}