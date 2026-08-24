import 'package:flutter/material.dart';

class ProfilePhotoStrip extends StatelessWidget {
  const ProfilePhotoStrip({
    required this.paths,
    required this.height,
    super.key,
  });

  final List<String> paths;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        paths.length,
        (index) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == paths.length - 1 ? 0 : 14),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                paths[index],
                height: height,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
