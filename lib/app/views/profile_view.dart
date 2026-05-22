import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/house_controller.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final houseCtrl = Get.find<HouseController>();

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kAppBar,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text('Profile',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: Obx(() {
        final username = auth.loggedInUsername.value;
        final avatarLetter = username.isNotEmpty ? username[0].toUpperCase() : '?';
        final house = houseCtrl.selectedHouse.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),

              Container(
                width: 100, height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: kCardColor,
                ),
                child: Center(
                  child: Text(avatarLetter,
                      style: const TextStyle(
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 16),

              Text(username,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 28),

              _Card(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const _SectionTitle(icon: '🏰', title: 'House Pilihanmu'),
                  const SizedBox(height: 10),
                  if (house != null)
                    Row(children: [
                      Text(house.emoji, style: const TextStyle(fontSize: 32)),
                      const SizedBox(width: 12),
                      Text(house.house,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                    ])
                  else
                    const Text(
                      'Belum memilih house.\nKunjungi halaman Houses untuk memilih.',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                ]),
              ),
              const SizedBox(height: 16),

              const _Card(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _SectionTitle(icon: '💬', title: 'Kesan & Pesan TPM'),
                  SizedBox(height: 12),
                  _KesanItem(
                    label: 'Kesan',
                    text:
                        'praktikumnya seru, aslabnya baik, ngajarnya enak, praktikumnya banyak liburnya hehehe, udah si itu aja',
                  ),
                  SizedBox(height: 12),
                  _KesanItem(
                    label: 'Pesan',
                    text:
                        'semoga nilai saya bagus wakoawkoawko',
                  ),
                ]),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity, height: 48,
                child: OutlinedButton.icon(
                  onPressed: auth.logout,
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text('Logout',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white54),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: kCardColor, borderRadius: BorderRadius.circular(14)),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String icon;
  final String title;
  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(icon, style: const TextStyle(fontSize: 18)),
      const SizedBox(width: 8),
      Text(title,
          style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15)),
    ]);
  }
}

class _KesanItem extends StatelessWidget {
  final String label;
  final String text;
  const _KesanItem({required this.label, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label,
          style: const TextStyle(
              color: Colors.white60, fontSize: 12, fontWeight: FontWeight.w600)),
      const SizedBox(height: 4),
      Text(text,
          style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.5)),
    ]);
  }
}
