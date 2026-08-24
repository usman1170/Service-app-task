import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/components/fade_slide_in.dart';
import '../../../core/theme/app_colors.dart';
import '../controllers/profile_details_controller.dart';
import '../widgets/profile_details_header.dart';
import '../widgets/profile_info_card.dart';
import '../widgets/profile_photo_strip.dart';
import '../widgets/profile_reviews_row.dart';
import '../widgets/profile_service_chip.dart';
import '../widgets/profile_stat_tile.dart';

class ProfileDetailsView extends GetView<ProfileDetailsController> {
  const ProfileDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final profile = controller.profile.value;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeSlideIn(
                child: ProfileDetailsHeader(
                  profile: profile,
                  heroTag: 'provider-avatar-${controller.providerKey.value}',
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 80),
                      child: Center(
                        child: Text(
                          profile.name,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 20),
                        ),
                      ),
                    ),
                    const Gap(12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 120),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.svgs.locationPin,
                            width: 18,
                            height: 18,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                          const Gap(8),
                          Text(
                            'Office address:',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 160),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          profile.address,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(fontSize: 14, height: 1.45),
                        ),
                      ),
                    ),
                    const Gap(16),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 200),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProfileStatTile(
                            value: profile.overallRating,
                            label: 'Overall rating',
                            leading: SvgPicture.asset(
                              Assets.svgs.rating,
                              width: 16,
                              height: 16,
                            ),
                          ),
                          const Gap(10),
                          ProfileStatTile(
                            value: profile.totalBookings,
                            label: 'Total Bookings',
                          ),
                          const Gap(10),
                          ProfileStatTile(
                            value: profile.servicesOffered,
                            label: 'Services offered',
                          ),
                        ],
                      ),
                    ),
                    const Gap(20),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 240),
                      child: _SectionTitle(title: 'About me'),
                    ),
                    const Gap(8),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 280),
                      child: Text(
                        profile.about,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.descriptionText,
                          height: 1.6,
                        ),
                      ),
                    ),
                    const Gap(20),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 320),
                      child: _SectionTitle(title: 'Services'),
                    ),
                    const Gap(14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 360),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: List.generate(
                          profile.serviceTags.length,
                          (index) => ProfileServiceChip(
                            label: profile.serviceTags[index],
                            isActive: index == 0,
                          ),
                        ),
                      ),
                    ),
                    const Gap(16),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        profile.serviceDescription,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.descriptionText,
                          height: 1.6,
                        ),
                      ),
                    ),
                    const Gap(14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 440),
                      child: ProfileInfoCard(
                        title: 'No of staffs',
                        children: [
                          Text(
                            profile.staffCount,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.descriptionText),
                          ),
                        ],
                      ),
                    ),
                    const Gap(14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 480),
                      child: ProfileInfoCard(
                        title: 'Reviews',
                        children: [
                          ProfileReviewsRow(
                            rating: profile.overallRating,
                            reviewSummary: profile.reviewSummary,
                            reviewAvatars: profile.reviewAvatars,
                          ),
                        ],
                      ),
                    ),
                    const Gap(20),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 520),
                      child: _SectionHeader(title: 'Photos & Videos'),
                    ),
                    const Gap(14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 560),
                      child: ProfilePhotoStrip(
                        paths: profile.mediaPaths,
                        height: 100,
                      ),
                    ),
                    const Gap(20),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 600),
                      child: _SectionTitle(title: 'Certification'),
                    ),
                    const Gap(14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 640),
                      child: ProfilePhotoStrip(
                        paths: profile.certificatePaths,
                        height: 100,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 16),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _SectionTitle(title: title)),
        const Gap(12),
        Text(
          'See all',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
