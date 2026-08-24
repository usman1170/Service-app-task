import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/theme/app_colors.dart';
import 'profile_avatar_stack.dart';

class ProfileReviewsRow extends StatelessWidget {
  const ProfileReviewsRow({
    required this.rating,
    required this.reviewSummary,
    required this.reviewAvatars,
    super.key,
  });

  final String rating;
  final String reviewSummary;
  final List<String> reviewAvatars;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.ratingBorder),
          ),
          child: Row(
            children: [
              SvgPicture.asset(Assets.svgs.rating, width: 16, height: 16),
              const Gap(8),
              Text(rating, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        const Gap(8),
        Expanded(
          child: Text(
            reviewSummary,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.descriptionText),
          ),
        ),
        const Gap(10),
        ProfileAvatarStack(paths: reviewAvatars),
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: AppColors.appBarButtonBackground,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            Assets.svgs.arrowForwardIos,
            width: 18,
            height: 18,
            colorFilter: const ColorFilter.mode(
              AppColors.textPrimaryBlack,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }
}
