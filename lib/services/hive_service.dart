import 'package:hive_flutter/hive_flutter.dart';
import '../models/favorite_model.dart';

class HiveService {
  static final Box<FavoriteModel> _favBox =
      Hive.box<FavoriteModel>('favoriteBox');

  static Future<void> addFavorite(FavoriteModel item) async {
    // Hindari duplikat per user
    final exists = _favBox.values
        .any((f) => f.idMeal == item.idMeal && f.username == item.username);
    if (!exists) {
      await _favBox.add(item);
    }
  }

  static List<FavoriteModel> getFavoritesByUsername(String username) {
    return _favBox.values.where((f) => f.username == username).toList();
  }

  static bool isFavoriteByUser(String idMeal, String username) {
    return _favBox.values
        .any((f) => f.idMeal == idMeal && f.username == username);
  }

  static Future<void> removeFavorite(String idMeal, String username) async {
    final keys = _favBox.keys.toList();
    final values = _favBox.values.toList();
    for (int i = 0; i < values.length; i++) {
      if (values[i].idMeal == idMeal && values[i].username == username) {
        await _favBox.delete(keys[i]);
        break;
      }
    }
  }
}
