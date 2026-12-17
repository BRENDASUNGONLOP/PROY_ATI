import 'package:flutter/material.dart';

import 'widgets/route_guard.dart';

import 'screens/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/request_account_screen.dart';
import 'screens/recovery_confirmation_screen.dart';

import 'screens/student_dashboard_screen.dart';
import 'screens/consulta_ati_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/activities_screen.dart';
import 'screens/reading_activity_screen.dart';
import 'screens/reading_summary_screen.dart';
import 'screens/vocabulary_screen.dart';
import 'screens/tutor_request_screen.dart';
import 'screens/tutor_request_confirmation_screen.dart';
import 'screens/academic_progress_screen.dart';

import 'screens/tutor_dashboard_screen.dart';

import 'screens/admin_dashboard_screen.dart';
import 'screens/admin_users_screen.dart';
import 'screens/admin_roles_screen.dart';
import 'screens/admin_settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  WidgetBuilder proteger(String rol, WidgetBuilder builder) {
    return (context) => RouteGuard(requiredRole: rol, builder: builder);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portal ATI',

      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),

      initialRoute: '/login',

      routes: {
        // RUTAS PUBLICAS

        '/login': (context) => const LoginScreen(),

        '/forgot-password': (context) => const ForgotPasswordScreen(),

        '/request-account': (context) => const RequestAccountScreen(),

        '/recovery-confirmation': (context) =>
            const RecoveryConfirmationScreen(),

        // RUTAS DEL ESTUDIANTE
        '/student-dashboard': proteger(
          'Estudiante',
          (_) => const StudentDashboardScreen(),
        ),

        '/consulta-ati': proteger(
          'Estudiante',
          (_) => const ConsultaAtiScreen(),
        ),

        '/mi-horario': proteger('Estudiante', (_) => const ScheduleScreen()),

        '/mis-actividades': proteger(
          'Estudiante',
          (_) => const ActivitiesScreen(),
        ),

        '/comprension-lectora': proteger(
          'Estudiante',
          (_) => const ReadingActivityScreen(),
        ),

        '/resumen-lectura': proteger(
          'Estudiante',
          (_) => const ReadingSummaryScreen(),
        ),

        '/practica-vocabulario': proteger(
          'Estudiante',
          (_) => const VocabularyScreen(),
        ),

        '/buscar-tutor': proteger(
          'Estudiante',
          (_) => const TutorRequestScreen(),
        ),

        '/solicitud-tutor-enviada': proteger(
          'Estudiante',
          (_) => const TutorRequestConfirmationScreen(),
        ),

        '/progreso-academico': proteger(
          'Estudiante',
          (_) => const AcademicProgressScreen(),
        ),

        // RUTAS DEL TUTOR
        '/tutor-dashboard': proteger(
          'Tutor',
          (_) => const TutorDashboardScreen(),
        ),

        // RUTAS DEL ADMINISTRADOR
        '/admin-dashboard': proteger(
          'Administrador',
          (_) => const AdminDashboardScreen(),
        ),

        '/admin-users': proteger(
          'Administrador',
          (_) => const AdminUsersScreen(),
        ),

        '/admin-roles': proteger(
          'Administrador',
          (_) => const AdminRolesScreen(),
        ),

        '/admin-settings': proteger(
          'Administrador',
          (_) => const AdminSettingsScreen(),
        ),
      },

      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }
}
