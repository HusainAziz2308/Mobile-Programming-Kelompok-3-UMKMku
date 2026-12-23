import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/routes/app_routes.dart';

/// Menghubungkan Firebase Auth, Firestore (peran) dan secure storage (token).
/// Token & peran juga disimpan di memori karena middleware tidak bisa menunggu.
class AuthService extends GetxService {
  static const _tokenKey = 'auth_token';
  static const _timeout = Duration(seconds: 15);
  final _storage = const FlutterSecureStorage();
  final _auth = FirebaseAuth.instance;
  final _users = FirebaseFirestore.instance.collection('users');
  StreamSubscription<User?>? _sub;

  String? token;
  String role = 'user'; // user | seller | admin

  bool get isLoggedIn => token != null && _auth.currentUser != null;

  String get homeRoute => switch (role) {
        'admin' => Routes.admin,
        'seller' => Routes.seller,
        _ => Routes.user,
      };

  /// Dipanggil sekali sebelum runApp untuk memulihkan sesi.
  Future<AuthService> init() async {
    try {
      final user = await _auth.authStateChanges().first;
      token = await _storage.read(key: _tokenKey);
      if (user != null && token != null) {
        role = await _fetchRole(user.uid);
      } else {
        await logout();
      }
    } catch (_) {
      await logout();
    }
    // Firebase memperbarui ID token berkala; simpan yang terbaru.
    _sub = _auth.idTokenChanges().listen((user) async {
      if (user == null || token == null) return;
      final fresh = await user.getIdToken();
      if (fresh != null && token != null) await _saveToken(fresh);
    });
    return this;
  }

  Future<void> login(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    try {
      role = await _fetchRole(cred.user!.uid);
      await _saveToken((await cred.user!.getIdToken())!);
    } catch (_) {
      await logout();
      rethrow;
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    try {
      await _users.doc(cred.user!.uid).set({
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      }).timeout(_timeout);
    } catch (_) {
      // Jangan tinggalkan akun tanpa profil.
      await cred.user!.delete();
      rethrow;
    }
    await _auth.signOut(); // pengguna masuk lewat halaman Login
  }

  Future<void> logout() async {
    token = null;
    role = 'user';
    await _storage.delete(key: _tokenKey);
    await _auth.signOut();
  }

  Future<String> _fetchRole(String uid) async {
    final doc = await _users.doc(uid).get().timeout(_timeout);
    return doc.data()?['role'] as String? ?? 'user';
  }

  Future<void> _saveToken(String value) async {
    token = value;
    await _storage.write(key: _tokenKey, value: value);
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
