import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ProfileServiceChip extends StatelessWidget {
  const ProfileServiceChip({
    required this.label,
    required this.isActive,
    super.key,
  });

  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.filterBorder,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: isActive ? AppColors.white : AppColors.primary,
          fontSize: 14,
        ),
      ),
    );
  }
}
