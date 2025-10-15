import 'package:flutter/material.dart';
import 'package:kirito/src/core/theme/app_theme.dart';

class UserInfoSection extends StatelessWidget {
  const UserInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          'Jane Doe',
          style: textTheme.headlineLarge,
        ),
        AppSpacing.verticalSpacingS,
        Text(
          '@janedoe',
          style: textTheme.titleMedium,
        ),
        AppSpacing.verticalSpacingM,
        Text(
          'Flutter Developer | UI/UX Enthusiast | Coffee Lover',
          textAlign: TextAlign.center,
          style: textTheme.bodyLarge,
        ),
      ],
    );
  }
}
