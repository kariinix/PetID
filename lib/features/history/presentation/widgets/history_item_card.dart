import 'dart:io';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HistoryItemCard extends StatelessWidget {
  const HistoryItemCard({
    super.key,
    required this.dateText,
    required this.speciesUa,
    required this.breedNameUa,
    required this.confidence,
    required this.imageUrl,
  });

  final String dateText;
  final String speciesUa;
  final String? breedNameUa;
  final double confidence;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    Widget _buildImage() {
      if (imageUrl.isEmpty) return const SizedBox.shrink();

      if (imageUrl.startsWith('http')) {
        return Image.network(imageUrl, fit: BoxFit.cover);
      }

      final file = File(imageUrl);
      if (!file.existsSync()) {
        return Container(
          color: AppColors.brownDark.withOpacity(0.2),
          child: const Icon(Icons.pets, color: AppColors.brownDark),
        );
      }

      return Image.file(file, fit: BoxFit.cover);
    }

    final isUnknownSpecies = speciesUa.toLowerCase().contains('Невідомо');
    final hasRealBreed =
        breedNameUa != null &&
            breedNameUa!.isNotEmpty &&
            breedNameUa! != 'Немає';

    final displaySpecies = isUnknownSpecies ? 'Невідомо' : speciesUa;
    final displayBreed = isUnknownSpecies
        ? 'Немає'
        : (hasRealBreed ? breedNameUa! : 'Немає');

    final bool showPercent =
        !isUnknownSpecies && hasRealBreed && confidence >= 0.80;
    final String displayPercent =
    showPercent ? '${(confidence * 100).round()}%' : '%';

    return Container(
      width: 344,
      height: 135,
      decoration: BoxDecoration(
        color: AppColors.orangePrimary,
        borderRadius: BorderRadius.circular(35),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: _buildImage(),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.resultLabel16,
                    children: [
                      const TextSpan(text: 'Дата: '),
                      TextSpan(
                        text: dateText,
                        style: AppTextStyles.resultValue16,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.resultLabel16,
                    children: [
                      const TextSpan(text: 'Тварина: '),
                      TextSpan(
                        text: displaySpecies,
                        style: AppTextStyles.resultValue16,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.resultLabel16,
                    children: [
                      const TextSpan(text: 'Порода: '),
                      TextSpan(
                        text: displayBreed,
                        style: AppTextStyles.resultValue16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: AppColors.accentLight,
              borderRadius: BorderRadius.circular(50),
            ),
            alignment: Alignment.center,
            child: Text(
              displayPercent,
              style: AppTextStyles.resultValue16.copyWith(
                fontSize: 14,
                color: AppColors.brownDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
