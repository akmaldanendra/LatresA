import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Filter by category: Beef, Chicken, Pork
  static Future<List<MealModel>> fetchMealsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/filter.php?c=$category'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> mealsJson = data['meals'] ?? [];
        return mealsJson.map((json) => MealModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil data makanan');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  // Lookup full meal details by id
  static Future<MealModel> fetchMealDetail(String idMeal) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/lookup.php?i=$idMeal'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> meals = data['meals'] ?? [];
        if (meals.isEmpty) throw Exception('Makanan tidak ditemukan');
        return MealModel.fromJson(meals[0]);
      } else {
        throw Exception('Gagal mengambil detail makanan');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
