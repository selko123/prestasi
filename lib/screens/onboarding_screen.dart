import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final User user;
  const OnboardingScreen({super.key, required this.user});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controller untuk mengambil teks dari input
  final _prodiController = TextEditingController();
  final _stambukController = TextEditingController();
  final _waController = TextEditingController();
  final _sosmedController = TextEditingController();
  final _bioController = TextEditingController();

  bool _isLoading = false;

  void _submitData() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Ambil domain (misal: @usu.ac.id) untuk pengelompokan kampus
      String domain = widget.user.email!.split('@')[1];

      try {
        await FirebaseFirestore.instance.collection('users').doc(widget.user.uid).set({
          'uid': widget.user.uid,
          'displayName': widget.user.displayName,
          'email': widget.user.email,
          'photoUrl': widget.user.photoURL,
          'prodi': _prodiController.text,
          'stambuk': _stambukController.text,
          'whatsapp': _waController.text,
          'sosmed': _sosmedController.text,
          'bio': _bioController.text,
          'campusDomain': domain, 
          'joinedAt': FieldValue.serverTimestamp(),
        });

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error simpan data: $e")),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lengkapi Profil Kamu")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(widget.user.photoURL ?? ""),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _prodiController,
                decoration: const InputDecoration(labelText: "Program Studi (Contoh: Informatika)", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _stambukController,
                decoration: const InputDecoration(labelText: "Stambuk/Angkatan (Contoh: 2021)", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _waController,
                decoration: const InputDecoration(labelText: "Nomor WhatsApp (Contoh: 62812xxx)", border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? "Wajib diisi agar bisa dihubungi tim" : null,
              ),
              const SizedBox(height: 15),
              // TextFormField(
              //   controller: _sosmedController,
              //   decoration: const InputDecoration(labelText: "Link Instagram/LinkedIn", border: OutlineInputBorder()),
              // ),
              // const SizedBox(height: 15),
              // TextFormField(
              //   controller: _bioController,
              //   maxLines: 3,
              //   decoration: const InputDecoration(labelText: "Bio Singkat (Keahlian kamu)", border: OutlineInputBorder()),
              // ),
              const SizedBox(height: 30),
              _isLoading 
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _submitData,
                    style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                    child: const Text("Masuk  "),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}