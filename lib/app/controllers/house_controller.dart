import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/house_model.dart';

class HouseController extends GetxController {
  final houses = <HouseModel>[].obs;
  final selectedHouse = Rxn<HouseModel>();
  final isLoading = false.obs;
  final errorMsg = ''.obs;

  static const _houseKey = 'selected_house';

  @override
  void onInit() {
    super.onInit();
    fetchHouses();
    loadSelectedHouse();
  }

  Future<void> fetchHouses() async {
    try {
      isLoading.value = true;
      errorMsg.value = '';
      final res = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/houses'),
      );
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        houses.value = data.map((e) => HouseModel.fromJson(e)).toList();
      } else {
        errorMsg.value = 'Gagal memuat houses (${res.statusCode})';
      }
    } catch (e) {
      errorMsg.value = 'Koneksi gagal: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSelectedHouse() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_houseKey);
    if (raw != null) {
      selectedHouse.value = HouseModel.fromJson(json.decode(raw));
    }
  }

  Future<void> selectHouse(HouseModel house) async {
    selectedHouse.value = house;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _houseKey,
      json.encode({
        'index': house.index,
        'house': house.house,
        'emoji': house.emoji,
        'animal': house.animal,
        'colors': house.colors,
        'founder': house.founder,
        'hp': house.hp,
        'ghost': house.ghost,
        'heads': house.heads,
      }),
    );
    Get.snackbar(
      'House Dipilih!',
      '${house.emoji} ${house.house} berhasil dipilih',
      backgroundColor: _houseColor(house.house),
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
    );
  }

  Color _houseColor(String name) {
    switch (name.toLowerCase()) {
      case 'gryffindor': return Colors.red[700]!;
      case 'slytherin':  return Colors.green[700]!;
      case 'hufflepuff': return Colors.amber[700]!;
      case 'ravenclaw':  return Colors.blue[700]!;
      default:           return Colors.purple;
    }
  }
}
