import 'package:get/get.dart';
import '../screens/login/login_view.dart';
import '../screens/main/main_view.dart';
import '../screens/detail/detail_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => LoginView()),
    GetPage(name: Routes.main, page: () => MainView()),
    GetPage(name: Routes.detail, page: () => DetailView()),
  ];
}
