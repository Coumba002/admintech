import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/login_page.dart';
import 'screens/admin_dashboard.dart';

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
        '/technicien': (context) => const _PlaceholderScreen(title: 'Espace Technicien'),
      },
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  const _PlaceholderScreen({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title, style: const TextStyle(fontSize: 24))),
    );
  }
}