import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get currentEmail => _authService.currentEmail;
  String? get currentUid => _authService.currentUid;

  /// Ambil username dari displayName Firebase Auth
  /// Fallback ke bagian sebelum '@' dari email jika displayName kosong
  String? get currentUsername =>
      (_user?.displayName != null && _user!.displayName!.isNotEmpty)
          ? _user!.displayName
          : _user?.email?.split('@').first;

  AuthProvider() {
    _authService.authStateChanges.listen((user) async {
      if (user != null) {
        // Reload untuk memastikan displayName sudah terupdate
        await user.reload();
        _user = FirebaseAuth.instance.currentUser;
      } else {
        _user = null;
      }
      notifyListeners();
    });
  }

  /// Login dengan email dan password Firebase Auth
  Future<bool> login({
    required String identifier,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      String email = identifier.trim();

      // Jika bukan email, cari username di Firestore
      if (!identifier.contains('@')) {
        final result = await FirebaseFirestore.instance
            .collection('users')
            .where('username', isEqualTo: identifier.trim())
            .limit(1)
            .get();

        if (result.docs.isEmpty) {
          _errorMessage = 'Username tidak ditemukan';
          _isLoading = false;
          notifyListeners();
          return false;
        }

        email = result.docs.first['email'];
      }

      await _authService.signIn(
        email: email,
        password: password,
      );

      // Reload user agar displayName dipastikan sudah ada
      await FirebaseAuth.instance.currentUser?.reload();
      _user = FirebaseAuth.instance.currentUser;

      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = AuthService.translateError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tidak terduga.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Daftar akun baru dengan email dan password Firebase Auth
  Future<bool> register({
    required String username,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final credential = await _authService.signUp(
        email: email,
        password: password,
      );

      await credential.user?.updateDisplayName(username);

      await FirebaseFirestore.instance
          .collection('users')
          .doc(credential.user!.uid)
          .set({
        'uid': credential.user!.uid,
        'username': username.trim(),
        'email': email.trim(),
        'createdAt': Timestamp.now(),
      });

      // Reload agar displayName langsung tersedia
      await credential.user?.reload();
      _user = FirebaseAuth.instance.currentUser;

      _isLoading = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = AuthService.translateError(e);
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tidak terduga.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logout dari Firebase
  Future<void> logout() async {
    await _authService.signOut();
    // _user akan diupdate otomatis via authStateChanges stream
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
