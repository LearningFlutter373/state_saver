import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  // Register User
  Future<void> registerUser(UserModel newUser) async {
    final prefs = await SharedPreferences.getInstance();

    // Save user data as JSON string
    final userJson = UserModel.encodeToJson(newUser);
    await prefs.setString('user_data', userJson);
    await prefs.setBool('is_logged_in', true);

    _user = newUser;
    _isLoggedIn = true;
    notifyListeners();
  }

  // Login User
  Future<bool> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user_data');

    if (userJson != null) {
      final savedUser = UserModel.decodeFromJson(userJson);

      if (savedUser.email == email && savedUser.password == password) {
        _user = savedUser;
        _isLoggedIn = true;
        await prefs.setBool('is_logged_in', true);
        notifyListeners();
        return true;
      }
    }
    return false;
  }

  // Load User on App Start (for Splash screen)
  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user_data');
    final isLogged = prefs.getBool('is_logged_in') ?? false;

    if (userJson != null && isLogged) {
      _user = UserModel.decodeFromJson(userJson);
      _isLoggedIn = true;
      notifyListeners();
    }
  }

  // Logout User
  Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

}
