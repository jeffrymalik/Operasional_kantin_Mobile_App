import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Generate kode kantin random 4 digit
  String _generateKode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final now = DateTime.now().millisecondsSinceEpoch;
    String kode = '';
    int seed = now;
    for (int i = 0; i < 4; i++) {
      kode += chars[seed % chars.length];
      seed = (seed ~/ chars.length) + i * 13;
    }
    return kode;
  }

  // Register Penjual
  Future<Map<String, dynamic>> registerPenjual({
    required String nama,
    required String namaKantin,
    required String email,
    required String password,
  }) async {
    try {
      // Buat akun di Firebase Auth
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      // Generate kode kantin unik
      String kode = _generateKode();

      // Pastikan kode unik di Firestore
      bool kodeExists = true;
      while (kodeExists) {
        final doc = await _firestore
            .collection('kantins')
            .where('kode', isEqualTo: kode)
            .get();
        if (doc.docs.isEmpty) {
          kodeExists = false;
        } else {
          kode = _generateKode();
        }
      }

      // Simpan data penjual ke Firestore
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'nama': nama,
        'email': email,
        'role': 'penjual',
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _firestore.collection('kantins').doc(uid).set({
        'uid': uid,
        'namaKantin': namaKantin,
        'namaPenjual': nama,
        'email': email,
        'kode': kode,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return {'success': true, 'kode': kode};
    } on FirebaseAuthException catch (e) {
      String pesan = 'Terjadi kesalahan';
      if (e.code == 'email-already-in-use') {
        pesan = 'Email sudah digunakan';
      } else if (e.code == 'weak-password') {
        pesan = 'Password terlalu lemah';
      } else if (e.code == 'invalid-email') {
        pesan = 'Format email tidak valid';
      }
      return {'success': false, 'message': pesan};
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  // Login Penjual
  Future<Map<String, dynamic>> loginPenjual({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      // Ambil data kantin
      final kantinDoc =
          await _firestore.collection('kantins').doc(uid).get();

      if (!kantinDoc.exists) {
        await _auth.signOut();
        return {'success': false, 'message': 'Akun penjual tidak ditemukan'};
      }

      return {
        'success': true,
        'kantin': kantinDoc.data(),
      };
    } on FirebaseAuthException catch (e) {
      String pesan = 'Terjadi kesalahan';
      if (e.code == 'user-not-found') {
        pesan = 'Email tidak terdaftar';
      } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
        pesan = 'Email atau password salah';
      } else if (e.code == 'invalid-email') {
        pesan = 'Format email tidak valid';
      }
      return {'success': false, 'message': pesan};
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Cek kode kantin (untuk pembeli)
  Future<Map<String, dynamic>> cekKodeKantin(String kode) async {
    try {
      final query = await _firestore
          .collection('kantins')
          .where('kode', isEqualTo: kode.toUpperCase())
          .get();

      if (query.docs.isEmpty) {
        return {'success': false, 'message': 'Kode kantin tidak ditemukan'};
      }

      return {
        'success': true,
        'kantin': query.docs.first.data(),
      };
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  // User saat ini
  User? get currentUser => _auth.currentUser;
}