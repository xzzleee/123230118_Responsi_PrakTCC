import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);


class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: kBgColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text('🧙🏻‍♂️', style: TextStyle(fontSize: 60)),
              const SizedBox(height: 8),
              const Text('Harry Potter App',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2)),
              const SizedBox(height: 4),
              Text('Masuk untuk melanjutkan',
                  style: TextStyle(color: Colors.grey[400], fontSize: 13)),
              const SizedBox(height: 32),

              Container(
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Login',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 20),

                    // Username
                    Obx(() => TextField(
                          controller: _usernameCtrl,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Username',
                            labelStyle: TextStyle(color: Colors.grey[300]),
                            prefixIcon: const Icon(Icons.person, color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white10,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            errorText: controller.usernameError.value,
                            errorStyle: const TextStyle(color: Colors.redAccent),
                            helperText: 'Minimal 5 karakter',
                            helperStyle: TextStyle(color: Colors.grey[400], fontSize: 11),
                          ),
                          textInputAction: TextInputAction.next,
                          onChanged: (_) => controller.usernameError.value = null,
                        )),
                    const SizedBox(height: 16),

                    // Password
                    Obx(() => TextField(
                          controller: _passwordCtrl,
                          style: const TextStyle(color: Colors.white),
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Password (NIM)',
                            labelStyle: TextStyle(color: Colors.grey[300]),
                            prefixIcon: const Icon(Icons.lock, color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white10,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            errorText: controller.passwordError.value,
                            errorStyle: const TextStyle(color: Colors.redAccent),
                          ),
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => controller.login(
                              _usernameCtrl.text.trim(), _passwordCtrl.text.trim()),
                          onChanged: (_) => controller.passwordError.value = null,
                        )),
                    const SizedBox(height: 24),

                    Obx(() => SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: controller.isLoading.value
                                ? null
                                : () => controller.login(
                                    _usernameCtrl.text.trim(),
                                    _passwordCtrl.text.trim()),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: kAppBar,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: controller.isLoading.value
                                ? const SizedBox(
                                    width: 20, height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2))
                                : const Text('Login',
                                    style: TextStyle(
                                        fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
