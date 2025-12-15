import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../service/login_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool isLoggedIn = false;
  String? username;
  String? accessToken;

  Future<bool> login(String username, String password) async {
    final result = await _service.login(username, password);

    if (result["success"] == true) {
      final data = result["data"];

      this.username = data["username"];
      accessToken = data["accessToken"];
      isLoggedIn = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("username", this.username!);
      await prefs.setString("accessToken", accessToken!);
      await prefs.setBool("isLoggedIn", true);

      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> loadFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    username = prefs.getString("username");
    accessToken = prefs.getString("accessToken");
    isLoggedIn = false;

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("username");
    await prefs.remove("accessToken");
    await prefs.remove("isLoggedIn");

    isLoggedIn = false;
    username = null;
    accessToken = null;

    notifyListeners();
  }
}
