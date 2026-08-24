import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../gen/assets.gen.dart';
import '../../../core/theme/app_colors.dart';
import '../models/provider_profile_data.dart';

class ProfileDetailsHeader extends StatelessWidget {
  const ProfileDetailsHeader({
    required this.profile,
    required this.heroTag,
    super.key,
  });

  final ProviderProfileData profile;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.of(context).padding.top;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  profile.coverPath,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.black.withValues(alpha: 0.18),
                    ),
                  ),
                ),
                Positioned(
                  top: topInset + 14,
                  left: 24,
                  child: _CircleButton(
                    onTap: Get.back,
                    child: SvgPicture.asset(
                      Assets.svgs.backArrow,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        AppColors.textPrimaryBlack,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 16,
                  bottom: 18,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        Text(
                          profile.statusLabel,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.primary),
                        ),
                        const Gap(8),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.filterBorder,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Gap(60),
          ],
        ),
        Positioned(
          top: 150,
          left: 0,
          right: 0,
          child: Center(
            child: Hero(
              tag: heroTag,
              child: ClipOval(
                child: Image.asset(
                  profile.avatarPath,
                  width: 96,
                  height: 96,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
