import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  // Password = 3 digit terakhir NIM 123230135 → "135"
  static const String _validPassword = '135';

  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isNotEmpty && password == _validPassword) {
      await AuthService.saveLogin(username);
      Get.offAllNamed(Routes.main);
    } else {
      Get.snackbar(
        'Login Gagal',
        'Username tidak boleh kosong dan Password harus $_validPassword',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
