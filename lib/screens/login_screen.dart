import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'onboarding_screen.dart'; 

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  bool isLoading = false;

  void handleLogin() async {
    setState(() {
      isLoading = true;
    });

    try {
      final user = await _authService.signInWithGoogleCampus();
      
      if (user != null) {
        // Extract domain kampus (misal dari budi@ui.ac.id -> ui.ac.id)
        String domainKampus = user.email!.split('@')[1];
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Berhasil login di server: $domainKampus")),
        );

        // Arahkan ke Halaman Lengkapi Data Diri (Onboarding)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen(user: user)),
        );
      }
    } catch (e) {
      // Tampilkan pesan error jika email bukan .ac.id
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo atau Icon Aplikasi
              Icon(Icons.school_rounded, size: 100, color: Colors.blueAccent),
              SizedBox(height: 20),
              
              Text(
                "CampusFolio",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              
              Text(
                "Temukan partner tim dan pamerkan portofolio-mu dari kampus yang sama.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              SizedBox(height: 50),

              // Tombol Login Google
              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton.icon(
                      onPressed: handleLogin,
                      icon: Icon(Icons.login),
                      label: Text("Masuk dengan Akun Kampus (.ac.id)"),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}