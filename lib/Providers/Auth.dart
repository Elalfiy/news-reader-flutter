import 'package:f_news/Model/user_model.dart';
import 'package:f_news/service/login_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? userModel; // null until the user logs in

  Future<void> login({required String email, required String password}) async {
    try {
      userModel = await Authservice.login(email: email, password: password);
    } catch (e) {
      userModel = null;
    }

    notifyListeners();
  }

  Future<void> sigup({
    required String name,
    required String contact,
    required String email,
    required String password,
  }) async {
    try {
      userModel = await Authservice.sigup(
        email: email,
        password: password,
        name: name,
        contact: contact,
      );
    } catch (e) {
      userModel = null;
    }

    notifyListeners();
  }
}
