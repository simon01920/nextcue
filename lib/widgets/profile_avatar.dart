import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The round profile picture, or the name's initial on the accent colour.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.url, required this.name, this.radius = 32});

  final String? url;
  final String name;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    final px = (radius * 2 * MediaQuery.devicePixelRatioOf(context)).round();
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.accent,
      foregroundImage: url == null
          ? null
          : ResizeImage(NetworkImage(url!), width: px, allowUpscaling: false),
      child: Text(initial,
          style: AppTextStyles.screenTitle
              .copyWith(fontSize: radius * 0.9, color: AppColors.accentInk)),
    );
  }
}
