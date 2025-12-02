import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class BreedCard extends StatelessWidget {
  const BreedCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.onMorePressed,
  });

  final String title;
  final String description;
  final String imageUrl;
  final VoidCallback onMorePressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 344,
        decoration: BoxDecoration(
          color: AppColors.brownMedium,
          borderRadius: BorderRadius.circular(35),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: AppTextStyles.sectionTitle24.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textLight,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                    ),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const ColoredBox(
                        color: Colors.black12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    description,
                    style: AppTextStyles.helper9.copyWith(
                      fontSize: 14,
                      color: AppColors.textLight,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: 190,
              height: 32,
              child: TextButton(
                onPressed: onMorePressed,
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.accentPeach,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(35),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: Text(
                  'Дізнатись більше',
                  style: AppTextStyles.button16Dark.copyWith(
                    fontWeight: FontWeight.w700,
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
