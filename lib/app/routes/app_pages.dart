import 'package:get/get.dart';

import '../core/transitions/fade_scale_transition.dart';
import '../modules/category_service/bindings/category_service_binding.dart';
import '../modules/category_service/views/category_service_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/profile_details/bindings/profile_details_binding.dart';
import '../modules/profile_details/views/profile_details_view.dart';
import '../modules/tabs/bindings/tabs_binding.dart';
import '../modules/tabs/views/tabs_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.TABS;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 260),
    ),
    GetPage(
      name: _Paths.CATEGORY_SERVICE,
      page: () => const CategoryServiceView(),
      binding: CategoryServiceBinding(),
      customTransition: FadeScaleTransition(),
      transitionDuration: const Duration(milliseconds: 320),
    ),
    GetPage(
      name: _Paths.TABS,
      page: () => const TabsView(),
      binding: TabsBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 260),
    ),
    GetPage(
      name: _Paths.PROFILE_DETAILS,
      page: () => const ProfileDetailsView(),
      binding: ProfileDetailsBinding(),
      customTransition: FadeScaleTransition(),
      transitionDuration: const Duration(milliseconds: 320),
    ),
  ];
}
