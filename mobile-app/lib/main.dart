import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/assignments_screen.dart';
import 'services/api_service.dart';

void main() {
  runApp(const XyzPhlebotomistApp());
}

class XyzPhlebotomistApp extends StatelessWidget {
  const XyzPhlebotomistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XYZ Phlebotomist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0369A1),
          secondary: const Color(0xFF0D9488),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: FutureBuilder<String?>(
        future: ApiService.getToken(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.data != null && snapshot.data!.isNotEmpty) {
            return const AssignmentsScreen();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}
