import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class AuthFormCard extends StatelessWidget {
  const AuthFormCard({
    super.key,
    required this.child,
    this.height,
  });

  final Widget child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335,
      constraints: BoxConstraints(
        minHeight: height ?? 0,
      ),
      decoration: BoxDecoration(
        color: AppColors.brownDark,
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 34,
        vertical: 24,
      ),
      child: child,
    );
  }
}
