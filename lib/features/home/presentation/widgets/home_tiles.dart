import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/rounded_card.dart';

class HomeTile extends StatelessWidget {
  const HomeTile({
    super.key,
    required this.color,
    required this.icon,
    required this.text,
    this.showAiBadge = false,
    this.onTap,
  });

  final Color color;
  final IconData icon;
  final String text;
  final bool showAiBadge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          RoundedCard(
            color: color,
            onTap: onTap,
            height: 120,
            child: Row(
              children: [
                const SizedBox(width: 50),
                Expanded(
                  child: Text(
                    text,
                    style: AppTextStyles.tileText16,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  AppIcons.chevronRight,
                  color: AppColors.textLight,
                  size: 26,
                ),
              ],
            ),
          ),

          Positioned(
            left: 18,
            top: -30,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.accentLight,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: AppColors.brownDark,
                size: 28,
              ),
            ),
          ),

          if (showAiBadge)
            Positioned(
              right: 26,
              top: -18,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 22, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Text(
                  'AI',
                  style: AppTextStyles.aiBadge,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class HomeTiles extends StatelessWidget {
  const HomeTiles({
    super.key,
    required this.isLoggedIn,
    required this.onAiTap,
    required this.onBreedsTap,
    required this.onAccountTap,
  });

  final bool isLoggedIn;
  final VoidCallback onAiTap;
  final VoidCallback onBreedsTap;
  final VoidCallback onAccountTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeTile(
          color: AppColors.orangePrimary,
          icon: AppIcons.camera,
          text: 'Тут можеш по фото \nперевірити породу тваринки',
          showAiBadge: true,
          onTap: onAiTap,
        ),
        const SizedBox(height: 16),
        HomeTile(
          color: AppColors.brownMedium,
          icon: AppIcons.paw,
          text: 'Тут можеш переглянути, \nякі породи тварин існують',
          onTap: onBreedsTap,
        ),
        const SizedBox(height: 16),
        HomeTile(
          color: AppColors.brownDark,
          icon: AppIcons.user,
          text: isLoggedIn
              ? 'Тут можеш переглянути\nдеталі свого акаунта та\nісторію перевірок'
              : 'Тут можеш зареєструватись або увійти, щоб відкрити\nдоступ до нових функцій',
          onTap: onAccountTap,
        ),
      ],
    );
  }
}
