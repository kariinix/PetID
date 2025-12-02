import 'package:flutter/material.dart';

class RoundedCard extends StatelessWidget {
  const RoundedCard({
    super.key,
    required this.color,
    this.height,
    this.onTap,
    required this.child,
  });

  final Color color;
  final double? height;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(35);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: radius,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: child,
        ),
      ),
    );
  }
}
