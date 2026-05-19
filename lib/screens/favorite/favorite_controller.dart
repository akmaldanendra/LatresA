import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/favorite_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class FavoriteController extends GetxController {
  var favorites = <FavoriteModel>[].obs;
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    username.value = await AuthService.getUsername() ?? 'Guest';
    loadFavorites();
  }

  void loadFavorites() {
    if (username.value.isNotEmpty) {
      favorites.value = HiveService.getFavoritesByUsername(username.value);
    }
  }

  void deleteFavorite(String idMeal, String name) {
    Get.defaultDialog(
      title: 'Hapus Favorit',
      middleText: 'Yakin ingin menghapus "$name" dari favorit?',
      textConfirm: 'Ya, Hapus',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        await HiveService.removeFavorite(idMeal, username.value);
        Get.back();
        loadFavorites();
        Get.snackbar('Berhasil', '$name dihapus dari favorit');
      },
    );
  }

  void logout() async {
    await AuthService.logout();
    Get.offAllNamed(Routes.login);
  }
}
