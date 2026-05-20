import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  Map<String, dynamic>? _user;
  bool _hasSeenOnboarding = false;
  bool _isHydrated = false;

  String? get token => _token;
  Map<String, dynamic>? get user => _user;
  bool get hasSeenOnboarding => _hasSeenOnboarding;
  bool get isHydrated => _isHydrated;
  bool get isAuthenticated => _token != null;

  AuthProvider() {
    init();
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    _hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;
    final userStr = prefs.getString('user');
    if (userStr != null) {
      _user = json.decode(userStr);
    }
    _isHydrated = true;
    notifyListeners();
  }

  Future<void> setAuth(Map<String, dynamic> user, String token) async {
    _user = user;
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('user', json.encode(user));
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _hasSeenOnboarding = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
