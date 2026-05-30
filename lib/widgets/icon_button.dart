import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class IconButtonCustom extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const IconButtonCustom({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: AppColors.primary),
      ),
    );
  }
}
