import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AuthTextLink extends StatelessWidget {
  const AuthTextLink({
    super.key,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
    this.buttonFilledColor,
  });

  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;
  final Color? buttonFilledColor;

  @override
  Widget build(BuildContext context) {
    final color = buttonFilledColor ?? AppColors.accentPeach;

    return Column(
      children: [
        const SizedBox(height: 20),
        Text(
          description,
          style: AppTextStyles.helper9.copyWith(fontSize: 12),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 170,
          height: 36,
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
              padding: EdgeInsets.zero,
            ),
            child: Text(
              buttonLabel,
              style: AppTextStyles.button16Dark.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
