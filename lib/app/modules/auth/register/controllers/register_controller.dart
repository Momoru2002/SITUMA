import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/services/auth_controller.dart';
import '../../../../routes/app_pages.dart';

class RegisterController extends GetxController {
  final AuthController _auth = Get.find<AuthController>();

  final txtNama = TextEditingController();
  final txtNim = TextEditingController();
  final txtProdi = TextEditingController();
  final txtUsername = TextEditingController();
  final txtPassword = TextEditingController();
  final txtConfirmPassword = TextEditingController();

  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirm = true.obs;
  final RxBool isLoading = false.obs;

  void togglePassword() => obscurePassword.value = !obscurePassword.value;
  void toggleConfirm() => obscureConfirm.value = !obscureConfirm.value;

  Future<void> submitRegister() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 400));

    final error = _auth.register(
      username: txtUsername.text,
      password: txtPassword.text,
      confirmPassword: txtConfirmPassword.text,
      nama: txtNama.text,
      nim: txtNim.text,
      prodi: txtProdi.text,
    );

    isLoading.value = false;

    if (error != null) {
      Get.snackbar(
        'Registrasi Gagal',
        error,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.black87,
      );
      return;
    }

    Get.snackbar(
      'Berhasil',
      'Akun berhasil dibuat, selamat datang!',
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.offAllNamed(Routes.MAIN);
  }

  @override
  void onClose() {
    txtNama.dispose();
    txtNim.dispose();
    txtProdi.dispose();
    txtUsername.dispose();
    txtPassword.dispose();
    txtConfirmPassword.dispose();
    super.onClose();
  }
}
