import 'package:get/get.dart';
import '../../models/meal_model.dart';
import '../../services/api_service.dart';

class DetailController extends GetxController {
  var meal = Rxn<MealModel>();
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    final String idMeal = Get.arguments as String;
    fetchDetail(idMeal);
  }

  void fetchDetail(String idMeal) async {
    isLoading.value = true;
    try {
      meal.value = await ApiService.fetchMealDetail(idMeal);
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat detail: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
