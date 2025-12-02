import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AiImagePreview extends StatefulWidget {
  const AiImagePreview({
    super.key,
    required this.image,
    required this.backText,
  });

  final XFile image;
  final String backText;

  @override
  State<AiImagePreview> createState() => _AiImagePreviewState();
}

class _AiImagePreviewState extends State<AiImagePreview> {
  bool _showBack = false;

  void _toggle() {
    if (widget.backText.isEmpty) return;
    setState(() => _showBack = !_showBack);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          final rotate = Tween(begin: 3.1415, end: 0.0).animate(animation);
          return AnimatedBuilder(
            animation: rotate,
            child: child,
            builder: (context, child) {
              final isUnder =
                  (child!.key == const ValueKey('back')) &&
                      rotate.value > 3.1415 / 2;
              final value = isUnder ? 3.1415 - rotate.value : rotate.value;

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(value),
                child: child,
              );
            },
          );
        },
        layoutBuilder: (current, previous) {
          return Stack(
            alignment: Alignment.center,
            children: [
              ...previous,
              if (current != null) current,
            ],
          );
        },
        child: _showBack
            ? _BackCard(
          key: const ValueKey('back'),
          text: widget.backText,
        )
            : _ImageCard(
          key: const ValueKey('front'),
          file: File(widget.image.path),
        ),
      ),
    );
  }
}

class _ImageCard extends StatelessWidget {
  const _ImageCard({super.key, required this.file});

  final File file;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 285,
      height: 285,
      decoration: BoxDecoration(
        color: AppColors.brownDark,
        borderRadius: BorderRadius.circular(40),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.file(
        file,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _BackCard extends StatelessWidget {
  const _BackCard({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 285,
      height: 285,
      decoration: BoxDecoration(
        color: AppColors.brownDark,
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.all(18),
      child: Center(
        child: SingleChildScrollView(
          child: Text(
            text,
            style: AppTextStyles.helper9.copyWith(
              fontSize: 12,
              color: AppColors.textLight,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
