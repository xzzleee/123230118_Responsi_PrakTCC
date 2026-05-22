import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final usernameError = RxnString();
  final passwordError = RxnString();
  final isLoading = false.obs;
  final loggedInUsername = ''.obs;

  static const String _nim = '123230118';
  static const String _keyLoggedIn = 'is_logged_in';
  static const String _keyUsername = 'Fadli';

  @override
  void onInit() {
    super.onInit();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(_keyLoggedIn) ?? false;
    if (loggedIn) {
      loggedInUsername.value = prefs.getString(_keyUsername) ?? '';
    }
  }

  Future<void> login(String username, String password) async {
    usernameError.value = null;
    passwordError.value = null;

    bool hasError = false;

    if (username.isEmpty) {
      usernameError.value = 'Username tidak boleh kosong';
      hasError = true;
    } else if (username.length < 5) {
      usernameError.value = 'Username minimal 5 karakter';
      hasError = true;
    }

    if (password.isEmpty) {
      passwordError.value = 'Password tidak boleh kosong';
      hasError = true;
    } else if (password != _nim) {
      passwordError.value = 'Password salah';
      hasError = true;
    }

    if (hasError) return;

    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 400));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, true);
    await prefs.setString(_keyUsername, username);
    loggedInUsername.value = username;

    isLoading.value = false;

    Get.snackbar(
      'Berhasil!',
      'Selamat datang, $username!',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
    );

    Get.offAllNamed(AppRoutes.HOME);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
    loggedInUsername.value = '';

    Get.offAllNamed(AppRoutes.LOGIN);

    Future.delayed(const Duration(milliseconds: 300), () {
      Get.snackbar(
        'Berhasil!',
        'Logout berhasil',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
        borderRadius: 10,
      );
    });
  }
}
