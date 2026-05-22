import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../models/spell_model.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);

class FavoriteSpellView extends GetView<SpellController> {
  const FavoriteSpellView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kAppBar,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text('Favorite Spell',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.favoriteSpells.isEmpty) {
          return const Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('💔', style: TextStyle(fontSize: 56)),
              SizedBox(height: 12),
              Text('Belum ada favorit',
                  style: TextStyle(color: Colors.white70, fontSize: 16)),
              SizedBox(height: 6),
              Text('Tap ❤️ di halaman Spells untuk menambahkan',
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
            ]),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: controller.favoriteSpells.length,
          itemBuilder: (_, i) =>
              _FavTile(spell: controller.favoriteSpells[i], ctrl: controller),
        );
      }),
    );
  }
}

class _FavTile extends StatelessWidget {
  final SpellModel spell;
  final SpellController ctrl;
  const _FavTile({required this.spell, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('fav_${spell.index}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
            color: Colors.red, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.delete, color: Colors.white, size: 28),
      ),
      onDismissed: (_) => ctrl.removeFavorite(spell),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
            color: kCardColor, borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          leading: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
                color: Colors.white12, borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Text('🪄', style: TextStyle(fontSize: 22))),
          ),
          title: Text(spell.spell,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text(spell.use,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
              maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => ctrl.removeFavorite(spell),
          ),
        ),
      ),
    );
  }
}
