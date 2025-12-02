import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AiResultCard extends StatelessWidget {
  const AiResultCard({
    super.key,
    required this.speciesUa,
    required this.breedNameUa,
    required this.confidence,
    required this.isRegistered,
  });

  final String speciesUa;
  final String breedNameUa;
  final double confidence;
  final bool isRegistered;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 285,
          decoration: BoxDecoration(
            color: AppColors.brownDark,
            borderRadius: BorderRadius.circular(35),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Результат',
                style: AppTextStyles.resultLabel16.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _line('Тварина:', speciesUa),
                    const SizedBox(height: 8),
                    _line('Порода:', breedNameUa),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Впевненість: ${(confidence * 100).round()}%',
                style: AppTextStyles.resultConfidence12,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 285,
          child: Text(
            isRegistered
                ? 'Натисни на фото, щоб побачити додаткову інформацію про результат.'
                : 'Для збереження результатів, можете зареєструватись та переглядати історію перевірок.',
            style: AppTextStyles.helper9.copyWith(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
  Widget _line(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.resultLabel16,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.resultValue16,
            textAlign: TextAlign.left,
            softWrap: true,
          ),
        ),
      ],
    );
  }
}
