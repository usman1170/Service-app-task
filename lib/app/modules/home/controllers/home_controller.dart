import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../routes/app_pages.dart';
import '../models/home_service_item.dart';
import '../models/top_provider_item.dart';

class HomeController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxList<HomeServiceItem> services = <HomeServiceItem>[
    HomeServiceItem(
      title: 'Cleaning',
      routeTitle: 'Home cleaning',
      iconPath: Assets.svgs.cleaning,
    ),
    HomeServiceItem(
      title: 'Carpentry',
      routeTitle: 'Carpentry',
      iconPath: Assets.svgs.carpantry,
    ),
    HomeServiceItem(
      title: 'Laundry',
      routeTitle: 'Laundry',
      iconPath: Assets.svgs.laundry,
    ),
    HomeServiceItem(
      title: 'Painting',
      routeTitle: 'Painting',
      iconPath: Assets.svgs.painting,
    ),
    HomeServiceItem(
      title: 'Logistics',
      routeTitle: 'Logistics',
      iconPath: Assets.svgs.logistics,
    ),
    HomeServiceItem(
      title: 'Cooking',
      routeTitle: 'Cooking',
      iconPath: Assets.svgs.cooking,
    ),
    HomeServiceItem(
      title: 'Electric work',
      routeTitle: 'Electric work',
      rasterIconPath: Assets.images.electrician.path,
    ),
    HomeServiceItem(
      title: 'Plumbing',
      routeTitle: 'Plumbing',
      iconPath: Assets.svgs.plumbing,
    ),
  ].obs;

  final RxList<TopProviderItem> topProviders = <TopProviderItem>[
    TopProviderItem(
      name: 'Sam Davies',
      imagePath: Assets.images.samDavies.path,
      categories: 'Cooking • Laundry • +2 more',
      rating: '4.9',
    ),
    TopProviderItem(
      name: 'Jonathan Ken',
      imagePath: Assets.images.jonathanKen.path,
      categories: 'Cleaning • Plumbing • +2 more',
      rating: '4.8',
    ),
    TopProviderItem(
      name: 'Sarah Milner',
      imagePath: Assets.images.sarahMilner.path,
      categories: 'Painting • Logistics • +2 more',
      rating: '4.7',
    ),
  ].obs;

  void onSearchChanged(String value) {
    searchQuery.value = value;
  }

  void openCategoryService(HomeServiceItem item) {
    Get.toNamed(Routes.CATEGORY_SERVICE, arguments: item.routeTitle);
  }

  void openProfileDetails(String providerName) {
    Get.toNamed(Routes.PROFILE_DETAILS, arguments: providerName);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
