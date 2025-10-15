import 'package:flutter/material.dart';
import 'package:kirito/src/core/theme/app_theme.dart';

class StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;

  const StatItem({
    super.key,
    required this.label,
    required this.value,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final iconTheme = Theme.of(context).iconTheme;

    return Column(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            color: iconTheme.color,
            size: 28,
          ),
          const SizedBox(height: 4),
        ],
        Text(
          value,
          style: textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.bodyMedium,
        ),
      ],
    );
  }
}
