import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  String _userName = '';
  String _userEmail = '';

  bool get isAuthenticated => _isAuthenticated;
  String get userName => _userName;
  String get userEmail => _userEmail;

  // Simulasi login (ganti dengan API call ke backend Anda)
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      // Simulasi delay network
      await Future.delayed(const Duration(seconds: 2));

      // Validasi sederhana (ganti dengan API call sebenarnya)
      if (email.isNotEmpty && password.isNotEmpty) {
        if (password.length < 6) {
          return {
            'success': false,
            'message': 'Password minimal 6 karakter'
          };
        }

        // Simpan status login
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userName', email.split('@')[0]);
        await prefs.setString('userEmail', email);

        _isAuthenticated = true;
        _userName = email.split('@')[0];
        _userEmail = email;
        notifyListeners();

        return {
          'success': true,
          'message': 'Login berhasil'
        };
      } else {
        return {
          'success': false,
          'message': 'Email dan password harus diisi'
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Terjadi kesalahan: ${e.toString()}'
      };
    }
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    _isAuthenticated = false;
    _userName = '';
    _userEmail = '';
    notifyListeners();
  }

  // Load user data
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool('isLoggedIn') ?? false;
    _userName = prefs.getString('userName') ?? '';
    _userEmail = prefs.getString('userEmail') ?? '';
    notifyListeners();
  }
}