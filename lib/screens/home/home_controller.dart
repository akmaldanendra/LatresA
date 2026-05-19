import 'package:get/get.dart';
import '../../models/meal_model.dart';
import '../../models/favorite_model.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../services/hive_service.dart';

class HomeController extends GetxController {
  var meals = <MealModel>[].obs;
  var isLoading = false.obs;
  var username = ''.obs;
  var selectedCategory = 'Beef'.obs;

  final List<String> categories = ['Beef', 'Chicken', 'Pork'];

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    username.value = await AuthService.getUsername() ?? 'Guest';
    fetchMeals(selectedCategory.value);
  }

  void fetchMeals(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    try {
      meals.value = await ApiService.fetchMealsByCategory(category);
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat makanan: $e');
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(String idMeal) {
    return HiveService.isFavoriteByUser(idMeal, username.value);
  }

  void toggleFavorite(MealModel meal) async {
    if (HiveService.isFavoriteByUser(meal.idMeal, username.value)) {
      await HiveService.removeFavorite(meal.idMeal, username.value);
      Get.snackbar('Favorit', '${meal.strMeal} dihapus dari favorit');
    } else {
      final fav = FavoriteModel(
        idMeal: meal.idMeal,
        strMeal: meal.strMeal,
        strCategory: selectedCategory.value,
        strArea: meal.strArea,
        strMealThumb: meal.strMealThumb,
        username: username.value,
      );
      await HiveService.addFavorite(fav);
      Get.snackbar('Favorit', '${meal.strMeal} ditambahkan ke favorit');
    }
    meals.refresh();
    update();
  }
}
