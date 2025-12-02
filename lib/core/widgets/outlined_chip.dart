import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class OutlinedChip extends StatelessWidget {
  const OutlinedChip({
    super.key,
    required this.label,
    this.textStyle = AppTextStyles.aiCaption10,
    this.borderColor = AppColors.accentLight,
    this.backgroundColor = Colors.transparent,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
  });

  final String label;
  final TextStyle textStyle;
  final Color borderColor;
  final Color backgroundColor;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      child: Text(label, style: textStyle),
    );
  }
}
