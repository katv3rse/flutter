import 'package:flutter/material.dart';

class User {
  final String email;
  final String role;

  User(this.email, this.role);
}

class AuthViewModel extends ChangeNotifier {
  User? loggedInUser;

  String? login(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return "Email and password required";
    }

    // fake login logic
    loggedInUser = User(email, "student");

    notifyListeners();
    return null;
  }

  void logout() {
    loggedInUser = null;
    notifyListeners();
  }
}
