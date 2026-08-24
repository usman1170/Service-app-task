import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../gen/assets.gen.dart';
import '../theme/app_colors.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    this.title,
    this.isBack = true,
    this.actions = const <Widget>[],
    super.key,
  });

  final String? title;
  final bool isBack;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.of(context).padding.top;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, topInset + 16, 24, 16),
      child: Row(
        children: [
          if (isBack) ...[
            _AppBarButton(
              onTap: Get.back,
              child: SvgPicture.asset(
                Assets.svgs.backArrow,
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimaryBlack,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const Gap(24),
          ],
          if (title != null)
            Expanded(
              child: Text(
                title!,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: 18),
              ),
            )
          else
            const Spacer(),
          if (actions.isNotEmpty) ...[const Gap(16), Row(children: actions)],
        ],
      ),
    );
  }
}

class _AppBarButton extends StatelessWidget {
  const _AppBarButton({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        width: 50,
        height: 50,
        decoration: const BoxDecoration(
          color: AppColors.appBarButtonBackground,
          shape: BoxShape.circle,
        ),
        child: Center(child: child),
      ),
    );
  }
}
