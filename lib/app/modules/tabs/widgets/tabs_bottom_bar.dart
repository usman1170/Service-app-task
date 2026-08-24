import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../core/theme/app_colors.dart';
import '../models/tab_item_data.dart';

class TabsBottomBar extends StatelessWidget {
  const TabsBottomBar({
    required this.items,
    required this.selectedIndex,
    required this.onTap,
    super.key,
  });

  final List<TabItemData> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 14, 4),
              child: Row(
                children: List.generate(
                  items.length,
                  (index) => Expanded(
                    child: _TabBarItem(
                      item: items[index],
                      isSelected: index == selectedIndex,
                      onTap: () => onTap(index),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBarItem extends StatelessWidget {
  const _TabBarItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final TabItemData item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color itemColor = isSelected
        ? AppColors.primary
        : AppColors.navInactive;
    final TextStyle? labelStyle = Theme.of(
      context,
    ).textTheme.titleSmall?.copyWith(color: itemColor);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              item.iconPath,
              width: isSelected ? 24 : 22,
              height: isSelected ? 24 : 22,
              colorFilter: ColorFilter.mode(itemColor, BlendMode.srcIn),
            ),
            const Gap(8),
            Text(item.label, style: labelStyle),
          ],
        ),
      ),
    );
  }
}
