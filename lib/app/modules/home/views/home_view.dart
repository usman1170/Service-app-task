import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';

import '../controllers/home_controller.dart';
import '../widgets/home_header_card.dart';
import '../widgets/home_section_header.dart';
import '../widgets/home_service_grid.dart';
import '../widgets/top_provider_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeaderCard(
              searchController: controller.searchController,
              onSearchChanged: controller.onSearchChanged,
            ),
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HomeSectionHeader(title: 'Services'),
                  const Gap(14),
                  HomeServiceGrid(
                    items: controller.services,
                    onItemTap: controller.openCategoryService,
                  ),
                  const Gap(16),
                  const HomeSectionHeader(title: 'Top providers'),
                  const Gap(12),
                  ...controller.topProviders.map(
                    (provider) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: TopProviderCard(
                        item: provider,
                        onTap: () =>
                            controller.openProfileDetails(provider.name),
                      ),
                    ),
                  ),
                  const Gap(18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
