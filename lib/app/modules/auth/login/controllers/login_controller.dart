import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/services/auth_controller.dart';
import '../../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final AuthController _auth = Get.find<AuthController>();

  final txtUsername = TextEditingController();
  final txtPassword = TextEditingController();

  final RxBool obscurePassword = true.obs;
  final RxBool isLoading = false.obs;

  void togglePassword() => obscurePassword.value = !obscurePassword.value;

  Future<void> submitLogin() async {
    isLoading.value = true;
    // Delay singkat supaya animasi loading terasa, meniru proses request.
    await Future.delayed(const Duration(milliseconds: 400));

    final error = _auth.login(txtUsername.text, txtPassword.text);
    isLoading.value = false;

    if (error != null) {
      Get.snackbar(
        'Login Gagal',
        error,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
      );
      return;
    }

    Get.offAllNamed(Routes.MAIN);
  }

  void goToRegister() => Get.toNamed(Routes.REGISTER);

  @override
  void onClose() {
    txtUsername.dispose();
    txtPassword.dispose();
    super.onClose();
  }
}
