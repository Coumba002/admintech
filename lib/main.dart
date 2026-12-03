import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/login_page.dart';
import 'screens/admin_dashboard.dart';
import 'screens/technician_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Senelec Express',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.blue.withOpacity(0.05),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF002D72),
          foregroundColor: Colors.white,
        ),
      ),
      home: HomeScreen(
        onLogout: () {
          // Action à faire lors de la déconnexion
        },
      ),
      routes: {
        '/admin': (context) =>  AdminDashboard(),
        '/technicien': (context) => const TechnicianDashboard(
              technicianName: 'Technicien démo',
              technicianZone: 'Dakar Centre',
            ),
      },
    );
  }
}
