import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class AiConfidenceText extends StatelessWidget {
  const AiConfidenceText({
    super.key,
    required this.confidence,
  });

  final double confidence;

  @override
  Widget build(BuildContext context) {
    final percent = (confidence * 100).toStringAsFixed(0);
    return Text(
      'Впевненість: $percent%',
      style: AppTextStyles.resultConfidence12,
      textAlign: TextAlign.center,
    );
  }
}
