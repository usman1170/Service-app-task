import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../core/theme/app_colors.dart';
import '../../../../gen/assets.gen.dart';

class HomeHeaderCard extends StatelessWidget {
  const HomeHeaderCard({
    required this.searchController,
    required this.onSearchChanged,
    super.key,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    const BorderRadius headerRadius = BorderRadius.vertical(
      bottom: Radius.circular(36),
    );
    final double topInset = MediaQuery.of(context).padding.top;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: headerRadius,
      ),
      child: ClipRRect(
        borderRadius: headerRadius,
        child: Stack(
          children: [
            const Positioned.fill(child: _HeaderBackgroundShape()),
            Padding(
              padding: EdgeInsets.fromLTRB(20, topInset + 16, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: Assets.images.janeMia.image(
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Gap(14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome,',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 18,
                                  ),
                            ),
                            Text(
                              'Jane 👋',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: AppColors.headerBellBackground,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            SvgPicture.asset(
                              Assets.svgs.bell,
                              width: 24,
                              height: 24,
                            ),
                            const Positioned(
                              top: -1,
                              right: -1,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: AppColors.notificationDot,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(padding: EdgeInsets.all(4)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Gap(22),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 290),
                    child: Text(
                      'What service do\nyou need?',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontSize: 24,
                        height: 1.25,
                      ),
                    ),
                  ),
                  const Gap(20),
                  SizedBox(
                    height: 46,
                    child: TextField(
                      controller: searchController,
                      onChanged: onSearchChanged,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textPrimaryBlack,
                        fontSize: 18,
                      ),
                      textAlignVertical: TextAlignVertical.center,
                      decoration: const InputDecoration().copyWith(
                        hintText: 'Search services, providers..',
                        hintStyle: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(
                              color: AppColors.searchHint,
                              fontSize: 16,
                            ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 0,
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 50,
                          minHeight: 18,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 18, right: 12),
                          child: SvgPicture.asset(
                            Assets.svgs.search,
                            width: 18,
                            height: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderBackgroundShape extends StatelessWidget {
  const _HeaderBackgroundShape();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -24,
          right: -6,
          bottom: -2,
          child: ClipPath(
            clipper: _HeaderShapeClipper(),
            child: Container(width: 300, color: AppColors.headerOverlay),
          ),
        ),
      ],
    );
  }
}

class _HeaderShapeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path()
      ..moveTo(size.width * 0.12, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.18, size.height * 0.31)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
