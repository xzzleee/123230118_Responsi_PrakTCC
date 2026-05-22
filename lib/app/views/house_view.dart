import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/house_controller.dart';
import '../models/house_model.dart';

const kBgColor   = Color.fromARGB(255, 33, 69, 101);
const kAppBar    = Color.fromARGB(255, 3, 24, 61);
const kCardColor = Color.fromARGB(255, 3, 24, 61);

class HouseView extends GetView<HouseController> {
  const HouseView({super.key});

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
        title: const Text('Harry Potter Houses',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: controller.fetchHouses,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
                style: ElevatedButton.styleFrom(backgroundColor: kCardColor),
              ),
            ]),
          );
        }

        return Column(
          children: [
            if (controller.selectedHouse.value != null)
              _SelectedBanner(house: controller.selectedHouse.value!),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Pilih House kamu:',
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: controller.houses.length,
                itemBuilder: (_, i) =>
                    _HouseTile(house: controller.houses[i], ctrl: controller),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _SelectedBanner extends StatelessWidget {
  final HouseModel house;
  const _SelectedBanner({required this.house});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white30),
      ),
      child: Row(
        children: [
          Text(house.emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('House Pilihanmu',
                style: TextStyle(color: Colors.white60, fontSize: 12)),
            Text(house.house,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ]),
          const Spacer(),
          const Icon(Icons.check_circle, color: Colors.white),
        ],
      ),
    );
  }
}

class _HouseTile extends StatelessWidget {
  final HouseModel house;
  final HouseController ctrl;
  const _HouseTile({required this.house, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = ctrl.selectedHouse.value?.index == house.index;
      return GestureDetector(
        onTap: () => ctrl.selectHouse(house),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCardColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? Colors.white : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Text(house.emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(house.house,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(house.founder,
                      style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ]),
              ),
              Checkbox(
                value: isSelected,
                onChanged: (_) => ctrl.selectHouse(house),
                activeColor: Colors.white,
                checkColor: kCardColor,
                side: const BorderSide(color: Colors.white54),
              ),
            ],
          ),
        ),
      );
    });
  }
}
