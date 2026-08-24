import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../routes/app_pages.dart';
import '../models/category_provider_item.dart';

class CategoryServiceController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString serviceTitle = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxList<CategoryProviderItem> providers = <CategoryProviderItem>[].obs;

  static final Map<String, List<CategoryProviderItem>> _providersByService = {
    'Home cleaning': [
      CategoryProviderItem(
        name: 'Jonathan Ken',
        imagePath: Assets.images.samDavies.path,
        rating: '4.9',
        reviewCount: '1.5k reviews',
        pricePerHour: '\$30/hr',
        isSaved: true,
      ),
      CategoryProviderItem(
        name: 'Elliot James',
        imagePath: Assets.images.elliotJames.path,
        rating: '4.5',
        reviewCount: '1.1k reviews',
        pricePerHour: '\$25/hr',
      ),
      CategoryProviderItem(
        name: 'Sarah Milner',
        imagePath: Assets.images.sarahMilner.path,
        rating: '4.7',
        reviewCount: '1.4k reviews',
        pricePerHour: '\$28/hr',
      ),
      CategoryProviderItem(
        name: 'Sam Davies',
        imagePath: Assets.images.samDavies.path,
        rating: '4.6',
        reviewCount: '2.2k reviews',
        pricePerHour: '\$22/hr',
      ),
      CategoryProviderItem(
        name: 'Jane Mia',
        imagePath: Assets.images.janeMia.path,
        rating: '4.8',
        reviewCount: '1.3k reviews',
        pricePerHour: '\$28/hr',
      ),
    ],
  };

  @override
  void onInit() {
    super.onInit();
    serviceTitle.value = (Get.arguments as String?) ?? 'Home cleaning';
    _applyFilter();
  }

  void onSearchChanged(String value) {
    searchQuery.value = value.trim().toLowerCase();
    _applyFilter();
  }

  void openProfileDetails(String providerName) {
    Get.toNamed(Routes.PROFILE_DETAILS, arguments: providerName);
  }

  void _applyFilter() {
    final List<CategoryProviderItem> source =
        _providersByService[serviceTitle.value] ?? _defaultProviders;
    if (searchQuery.value.isEmpty) {
      providers.assignAll(source);
      return;
    }
    providers.assignAll(
      source.where(
        (item) => item.name.toLowerCase().contains(searchQuery.value),
      ),
    );
  }

  List<CategoryProviderItem> get _defaultProviders => [
    CategoryProviderItem(
      name: 'Sam Davies',
      imagePath: Assets.images.samDavies.path,
      rating: '4.9',
      reviewCount: '1.8k reviews',
      pricePerHour: '\$24/hr',
    ),
    CategoryProviderItem(
      name: 'Sarah Milner',
      imagePath: Assets.images.sarahMilner.path,
      rating: '4.7',
      reviewCount: '1.2k reviews',
      pricePerHour: '\$26/hr',
    ),
  ];
}
