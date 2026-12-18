import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'services/firebase_auth_service.dart';
import 'services/http_doctor_api.dart';
import 'data/sqflite_appointment_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MediBookApp(
      auth: FirebaseAuthService(),
      api: HttpDoctorApi(),
      store: SqfliteAppointmentStore(),
    ),
  );
}
