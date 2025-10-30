import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../views/home_page.dart';
import '../views/login_page.dart';

class AuthController extends GetxController {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
  final Rxn<GoogleSignInAccount> googleAccount = Rxn<GoogleSignInAccount>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final acceptTerms = false.obs;
  final isLoading = false.obs;
  final showPassword = false.obs;

  @override
  void onInit() {
    super.onInit();
    _googleSignIn.onCurrentUserChanged.listen((account) {
      googleAccount.value = account;
    });
    _googleSignIn.signInSilently();
  }

  Future<void> loginWithEmail() async {
    final email = emailController.text.trim();
    final pass = passwordController.text;

    if (email.isEmpty || pass.isEmpty) {
      Get.snackbar('Error', 'Email dan password wajib diisi');
      return;
    }

    if (!acceptTerms.value) {
      Get.snackbar('Error', 'Harus menyetujui Privacy Policy & Terms');
      return;
    }

    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 1)); // simulasi API
      Get.off(() => HomePage());
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final account = await _googleSignIn.signIn();
      googleAccount.value = account;
      if (account != null) {
        Get.off(() => HomePage());
      }
    } catch (e) {
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    googleAccount.value = null;
    Get.offAll(() => LoginPage());
  }
}
