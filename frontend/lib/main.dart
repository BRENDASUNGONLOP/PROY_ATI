
import 'package:flutter/material.dart';
import 'screens/activities_screen.dart';
import 'screens/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/request_account_screen.dart';
import 'screens/recovery_confirmation_screen.dart';
import 'screens/student_dashboard_screen.dart';
import 'screens/consulta_ati_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/reading_activity_screen.dart';
import 'screens/reading_summary_screen.dart';
import 'screens/vocabulary_screen.dart';
import 'screens/tutor_request_screen.dart';
import 'screens/tutor_request_confirmation_screen.dart';
import 'screens/academic_progress_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portal ATI',

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),

      initialRoute: '/login',

      routes: {
        '/login': (context) =>
            const LoginScreen(),

        '/forgot-password': (context) =>
            const ForgotPasswordScreen(),

        '/request-account': (context) =>
            const RequestAccountScreen(),

        '/recovery-confirmation': (context) =>
            const RecoveryConfirmationScreen(),

        '/student-dashboard': (context) =>
            const StudentDashboardScreen(),

        '/consulta-ati': (context) =>
            const ConsultaAtiScreen(),

        '/mi-horario': (context) =>
            const ScheduleScreen(),
        '/mis-actividades': (context) =>
            const ActivitiesScreen(),

        '/comprension-lectora': (context) =>
            const ReadingActivityScreen(),
       
         '/resumen-lectura': (context) =>
            const ReadingSummaryScreen(),

            '/practica-vocabulario': (context) =>
            const VocabularyScreen(),

            '/buscar-tutor': (context) =>
              const TutorRequestScreen(),

              '/solicitud-tutor-enviada': (context) =>
               const TutorRequestConfirmationScreen(),

              
      },
    );
  }
}
