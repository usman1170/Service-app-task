import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ProfileAvatarStack extends StatelessWidget {
  const ProfileAvatarStack({required this.paths, super.key});

  final List<String> paths;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 38,
      alignment: Alignment.centerLeft,
      child: Stack(
        children: List.generate(
          paths.length,
          (index) => Positioned(
            left: index * 22,
            child: Container(
              width: 38,
              height: 38,
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(paths[index], fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
