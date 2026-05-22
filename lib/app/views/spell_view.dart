import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../models/spell_model.dart';
import '../routes/app_routes.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);

class SpellView extends GetView<SpellController> {
  const SpellView({super.key});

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
        title: const Text('Harry Potter Spells Gallery',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () => Get.toNamed(AppRoutes.FAV_SPELLS),
          ),
        ],
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        }
        if (controller.errorMsg.value.isNotEmpty) {
          return Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 56),
              const SizedBox(height: 12),
              Text(controller.errorMsg.value,
                  style: const TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: controller.fetchSpells,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
                style: ElevatedButton.styleFrom(backgroundColor: kCardColor),
              ),
            ]),
          );
        }
        return RefreshIndicator(
          onRefresh: controller.fetchSpells,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: controller.spells.length,
            itemBuilder: (_, i) =>
                _SpellTile(spell: controller.spells[i], ctrl: controller),
          ),
        );
      }),
    );
  }
}

class _SpellTile extends StatelessWidget {
  final SpellModel spell;
  final SpellController ctrl;
  const _SpellTile({required this.spell, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      ctrl.favoriteSpells.length;  
      final fav = ctrl.isFavorite(spell.index);
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          leading: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: Colors.white12,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(child: Text('🪄', style: TextStyle(fontSize: 22))),
          ),
          title: Text(spell.spell,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle: Text(spell.use,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
              maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: IconButton(
            icon: Icon(
              fav ? Icons.favorite : Icons.favorite_border,
              color: fav ? Colors.white : Colors.white70,
            ),
            onPressed: () => ctrl.toggleFavorite(spell),
          ),
        ),
      );
    });
  }
}
