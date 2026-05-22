import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';
import '../controllers/house_controller.dart';
import '../views/login_view.dart';
import '../views/home_view.dart';
import '../views/spell_view.dart';
import '../views/favorite_spell_view.dart';
import '../views/house_view.dart';
import '../views/profile_view.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController(), fenix: true);
      }),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController(), fenix: true);
      }),
    ),
    GetPage(
      name: AppRoutes.SPELLS,
      page: () => const SpellView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SpellController(), fenix: true);
      }),
    ),
    GetPage(
      name: AppRoutes.FAV_SPELLS,
      page: () => const FavoriteSpellView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SpellController(), fenix: true);
      }),
    ),
    GetPage(
      name: AppRoutes.HOUSES,
      page: () => const HouseView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HouseController(), fenix: true);
      }),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfileView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AuthController(), fenix: true);
        Get.lazyPut(() => HouseController(), fenix: true);
      }),
    ),
  ];
}
