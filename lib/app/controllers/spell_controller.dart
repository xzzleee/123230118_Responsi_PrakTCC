import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/spell_model.dart';

class SpellController extends GetxController {
  final spells = <SpellModel>[].obs;
  final favoriteSpells = <SpellModel>[].obs;
  final isLoading = false.obs;
  final errorMsg = ''.obs;

  static const _favKey = 'favorite_spells';

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    loadFavorites();
  }

  Future<void> fetchSpells() async {
    try {
      isLoading.value = true;
      errorMsg.value = '';
      final res = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'),
      );
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        spells.value = data.map((e) => SpellModel.fromJson(e)).toList();
      } else {
        errorMsg.value = 'Gagal memuat data (${res.statusCode})';
      }
    } catch (e) {
      errorMsg.value = 'Koneksi gagal: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_favKey) ?? [];
    favoriteSpells.value = raw
        .map((e) => SpellModel.fromJson(json.decode(e)))
        .toList();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = favoriteSpells.map((s) => json.encode(s.toJson())).toList();
    await prefs.setStringList(_favKey, encoded);
  }

  bool isFavorite(int index) =>
      favoriteSpells.any((s) => s.index == index);

  void toggleFavorite(SpellModel spell) {
    if (isFavorite(spell.index)) {
      favoriteSpells.removeWhere((s) => s.index == spell.index);
      _saveFavorites();
      Get.snackbar(
        'Dihapus',
        '${spell.spell} dihapus dari favorit',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
        borderRadius: 10,
        duration: const Duration(seconds: 2),
      );
    } else {
      favoriteSpells.add(spell);
      _saveFavorites();
      Get.snackbar(
        'Ditambahkan!',
        '${spell.spell} ditambahkan ke favorit',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
        borderRadius: 10,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void removeFavorite(SpellModel spell) {
    favoriteSpells.removeWhere((s) => s.index == spell.index);
    _saveFavorites();
    Get.snackbar(
      'Dihapus',
      '${spell.spell} dihapus dari favorit',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
    );
  }
}
