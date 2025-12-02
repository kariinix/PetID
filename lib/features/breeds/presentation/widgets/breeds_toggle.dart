import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

enum BreedsToggleValue { cats, dogs }

class BreedsToggle extends StatelessWidget {
  const BreedsToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final BreedsToggleValue value;
  final ValueChanged<BreedsToggleValue> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 344,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.accentPeach,
        borderRadius: BorderRadius.circular(100),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _buildItem(
            label: 'Котики',
            selected: value == BreedsToggleValue.cats,
            onTap: () => onChanged(BreedsToggleValue.cats),
          ),
          _buildItem(
            label: 'Песики',
            selected: value == BreedsToggleValue.dogs,
            onTap: () => onChanged(BreedsToggleValue.dogs),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.brownMedium : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            label,
            style: selected
                ? AppTextStyles.sectionTitle24.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppColors.textLight,
            )
                : AppTextStyles.sectionTitle24.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.brownDark,
            ),
          ),
        ),
      ),
    );
  }
}
