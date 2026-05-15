import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart'; // Pastikan file ini sudah kamu buat

void main() async {
  // Wajib ada agar Firebase bisa jalan sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

// --- KELAS MYAPP YANG TADI HILANG ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusFolio',
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug merah
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true, // Pakai desain modern UI Google
      ),
      // Aplikasi pertama kali buka akan lari ke LoginScreen
      home: LoginScreen(), 
    );
  }
}