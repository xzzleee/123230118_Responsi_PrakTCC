import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);

class HomeView extends GetView<AuthController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {  
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kAppBar,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: controller.logout,
          ),
        ],
        elevation: 0,
      ),
      body: Obx(() {
        final username = controller.loggedInUsername.value;
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, ${username.isEmpty ? 'Pengguna' : username}!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Selamat datang di Harry Potter App',
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(height: 36),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _MenuCard(icon: '🪄', label: 'Spells',
                        onTap: () => Get.toNamed(AppRoutes.SPELLS)),
                    _MenuCard(icon: '🏰', label: 'Houses',
                        onTap: () => Get.toNamed(AppRoutes.HOUSES)),
                    _MenuCard(icon: '👤', label: 'Profile',
                        onTap: () => Get.toNamed(AppRoutes.PROFILE)),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _MenuCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(label,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
