import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final String? currentUser = await StorageService.getCurrentUser();

  runApp(AgroGuideApp(initialUser: currentUser));
}

class AgroGuideApp extends StatelessWidget {
  final String? initialUser;

  const AgroGuideApp({super.key, this.initialUser});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agro Guide',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: initialUser != null
          ? HomeScreen(username: initialUser!)
          : const AuthScreen(),
    );
  }
}