import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gap/gap.dart';

import '../../../core/components/fade_slide_in.dart';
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
            FadeSlideIn(
              child: HomeHeaderCard(
                searchController: controller.searchController,
                onSearchChanged: controller.onSearchChanged,
              ),
            ),
            const Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const FadeSlideIn(
                    delay: Duration(milliseconds: 80),
                    child: HomeSectionHeader(title: 'Services'),
                  ),
                  const Gap(14),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 140),
                    child: HomeServiceGrid(
                      items: controller.services,
                      onItemTap: controller.openCategoryService,
                    ),
                  ),
                  const Gap(16),
                  const FadeSlideIn(
                    delay: Duration(milliseconds: 200),
                    child: HomeSectionHeader(title: 'Top providers'),
                  ),
                  const Gap(12),
                  ...controller.topProviders.asMap().entries.map(
                    (entry) => FadeSlideIn(
                      delay: Duration(milliseconds: 240 + (entry.key * 60)),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: TopProviderCard(
                          item: entry.value,
                          heroTag: 'provider-avatar-${entry.value.name}',
                          onTap: () =>
                              controller.openProfileDetails(entry.value.name),
                        ),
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
