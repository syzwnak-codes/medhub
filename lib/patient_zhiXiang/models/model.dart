class Appointment {
  final String doctorName;
  final DateTime appointmentTime;
  final String instructions;

  Appointment({
    required this.doctorName,
    required this.appointmentTime,
    required this.instructions,
  });
}

class Feedback {
  final String userId;
  final String message;
  final DateTime timestamp;

  Feedback({required this.userId, required this.message, required this.timestamp});
}

class Prescription {
  final String medicationName;
  final String dosage;
  final String usageInstructions;

  Prescription({required this.medicationName, required this.dosage, required this.usageInstructions});
}

class SelfDiagnosisGuideline {
  final String condition;
  final String advice;

  SelfDiagnosisGuideline({required this.condition, required this.advice});
}
