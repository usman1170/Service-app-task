import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/components/custom_app_bar.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/category_service_controller.dart';
import '../widgets/category_provider_card.dart';

class CategoryServiceView extends GetView<CategoryServiceController> {
  const CategoryServiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: ColoredBox(
        color: AppColors.white,
        child: Obx(
          () => Column(
            children: [
              CustomAppBar(title: controller.serviceTitle.value),
              Expanded(
                child: ClipRect(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.searchController,
                                onChanged: controller.onSearchChanged,
                                decoration: InputDecoration(
                                  hintText: 'Search providers',
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: AppColors.searchHint),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 18,
                                      right: 14,
                                    ),
                                    child: SvgPicture.asset(
                                      Assets.svgs.search,
                                      width: 22,
                                      height: 22,
                                    ),
                                  ),
                                  prefixIconConstraints: const BoxConstraints(
                                    minWidth: 56,
                                    minHeight: 24,
                                  ),
                                ),
                              ),
                            ),
                            const Gap(12),
                            _FilterButton(),
                          ],
                        ),
                        const Gap(20),
                        ...controller.providers.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: CategoryProviderCard(
                              item: item,
                              onTap: () =>
                                  controller.openProfileDetails(item.name),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 64,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1.6),
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          Assets.svgs.filter,
          width: 24,
          height: 24,
          colorFilter: const ColorFilter.mode(
            AppColors.textPrimaryBlack,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
