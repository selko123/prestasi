import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<User?> signInWithGoogleCampus() async {
    try {
      // Mulai proses login Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // User membatalkan login

      // Validasi Domain Email Kampus (Contoh: .ac.id)
      if (!googleUser.email.endsWith('.ac.id')) {
        // Jika bukan email kampus, paksa logout dan tolak akses
        await _googleSignIn.disconnect();
        throw Exception("ini bukan akun kampus");
      }

      // Jika lolos validasi, dapatkan kredensial
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in ke Firebase
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      return userCredential.user;

    } catch (e) {
      print("Error saat login: $e");
      rethrow;
    }
  }

  // Fungsi untuk logout
  Future<void> signOut() async {
    await _googleSignIn.disconnect();
    await _auth.signOut();
  }
}