import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar.home({super.key})
      : isHome = true,
        title = null,
        onBack = null;

  const AppAppBar.inner({
    super.key,
    this.title,
    this.onBack,
  }) : isHome = false;

  final bool isHome;
  final String? title;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(170);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      padding: EdgeInsets.only(
        top: topPadding + 52,
        left: 18,
        right: 24,
        bottom: 16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.brownDark,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(50),
        ),
      ),
      child: isHome ? _buildHomeLogo() : _buildInnerLogo(),
    );
  }

  Widget _buildHomeLogo() {
    return const Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: _LogoRow(
          assetPath: 'assets/images/pet.png',
          imageHeight: 66,
          fontSize: 66,
        ),
      ),
    );
  }

  Widget _buildInnerLogo() {
    return const Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: _LogoRow(
          assetPath: 'assets/images/pets.png',
          imageHeight: 56,
          fontSize: 56,
        ),
      ),
    );
  }
}

class _LogoRow extends StatelessWidget {
  const _LogoRow({
    required this.assetPath,
    required this.imageHeight,
    required this.fontSize,
  });

  final String assetPath;
  final double imageHeight;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTextStyles.logo.copyWith(fontSize: fontSize);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Pet', style: textStyle),
        const SizedBox(width: 12),
        Image.asset(
          assetPath,
          height: imageHeight,
        ),
        const SizedBox(width: 12),
        Text('ID', style: textStyle),
      ],
    );
  }
}
