import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../core/components/pressable_scale.dart';
import '../../../core/theme/app_colors.dart';
import '../models/home_service_item.dart';

class HomeServiceGrid extends StatelessWidget {
  const HomeServiceGrid({
    required this.items,
    required this.onItemTap,
    super.key,
  });

  final List<HomeServiceItem> items;
  final ValueChanged<HomeServiceItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    final List<List<HomeServiceItem>> rows = [
      items.sublist(0, 4),
      items.sublist(4, 8),
    ];

    return Column(
      children: [
        _ServiceRow(items: rows.first, onItemTap: onItemTap),
        const Gap(16),
        _ServiceRow(items: rows.last, onItemTap: onItemTap),
      ],
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.items, required this.onItemTap});

  final List<HomeServiceItem> items;
  final ValueChanged<HomeServiceItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        items.length,
        (index) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == items.length - 1 ? 0 : 10),
            child: _ServiceItem(
              item: items[index],
              onTap: () => onItemTap(items[index]),
            ),
          ),
        ),
      ),
    );
  }
}

class _ServiceItem extends StatelessWidget {
  const _ServiceItem({required this.item, required this.onTap});

  final HomeServiceItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.95,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.serviceCircleBackground,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(16),
            child: item.rasterIconPath != null
                ? Image.asset(item.rasterIconPath!, fit: BoxFit.contain)
                : SvgPicture.asset(item.iconPath!),
          ),
          const Gap(10),
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textPrimaryBlack),
          ),
        ],
      ),
    );
  }
}
