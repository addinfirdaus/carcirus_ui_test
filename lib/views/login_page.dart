import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../widget/logo_widget.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  final AuthController c = Get.find<AuthController>();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LogoWidget(),
              const SizedBox(height: 12),
              const Text(
                'Welcome Back',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Log in to your account using email or social networks',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 22),

              // Email
              const Text(
                'Email',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: c.emailController,
                decoration: InputDecoration(
                  hintText: 'Input your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextButton(
                    onPressed: () =>
                        Get.snackbar('Forgot Password', 'Belum diimplementasi'),
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(color: Color(0xFF2AA67A)),
                    ),
                  ),
                ],
              ),
              Obx(
                    () => TextField(
                  controller: c.passwordController,
                  obscureText: !c.showPassword.value,
                  decoration: InputDecoration(
                    hintText: 'Input your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () => c.showPassword.toggle(),
                      icon: Icon(
                        c.showPassword.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Terms checkbox
              Row(
                children: [
                  Obx(
                        () => Checkbox(
                      value: c.acceptTerms.value,
                      activeColor: const Color(0xFF3DBC81),
                      // warna kotak saat aktif
                      checkColor: Colors.white,
                      // warna centangnya (opsional)
                      onChanged: (v) => c.acceptTerms.value = v ?? false,
                    ),
                  ),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        text: 'I have read and accept the ',
                        style: TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: Color(0xFF2AA67A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(text: ' & '),
                          TextSpan(
                            text: 'Terms and Conditions',
                            style: TextStyle(
                              color: Color(0xFF2AA67A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Login button
              Obx(
                    () => SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: c.isLoading.value
                        ? null
                        : () => c.loginWithEmail(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3DBC81),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: c.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Center(
                child: Wrap(
                  children: [
                    const Text("Didn't have account? "),
                    GestureDetector(
                      onTap: () => Get.snackbar('Sign Up', 'Open sign up page'),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Color(0xFF2AA67A),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('Or Sign In with'),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 18),

              // === Google Sign-In with animation ===
              Obx(
                    () => GestureDetector(
                  onTap: c.isLoading.value
                      ? null
                      : () async {
                    c.isLoading.value = true;

                    // Tampilkan overlay loading
                    Get.dialog(
                      Center(
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF3DBC81),
                            ),
                          ),
                        ),
                      ),
                      barrierDismissible: false,
                    );

                    await c.signInWithGoogle();

                    // Tutup loading dialog
                    c.isLoading.value = false;

                    // Arahkan ke HomePage dengan animasi halus
                    Get.off(
                          () => HomePage(),
                      transition: Transition.leftToRight,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.linearToEaseOut,
                    );
                  },

                  //
                  // Obx(
                  //       () => GestureDetector(
                  //         onTap: c.isLoading.value
                  //             ? null
                  //             : () async {
                  //           await c.signInWithGoogle();
                  //           if (Get.isDialogOpen ?? false) Get.back();
                  //           c.isLoading.value = false;
                  //           // Arahkan ke HomePage dengan animasi halus
                  //           Get.off(
                  //                 () => HomePage(),
                  //             transition: Transition.fadeIn,
                  //             duration:
                  //             const Duration(milliseconds: 600),
                  //             curve: Curves.easeInOut,
                  //           );
                  //           // if (!c.isLoading.value) {
                  //           //   Get.off(
                  //           //         () => HomePage(),
                  //           //     transition: Transition.topLevel, // atau Transition.rightToLeft
                  //           //     duration: const Duration(milliseconds: 500), // smooth 0.5 detik
                  //           //     curve: Curves.easeInCubic, // animasi halus
                  //           //   );
                  //           // }
                  //         },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/google_logo.png',
                          width: 22,
                          height: 22,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Continue with Google',
                          style: TextStyle(fontSize: 16),
                        ),
                        if (c.isLoading.value) ...[
                          const SizedBox(width: 12),
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
