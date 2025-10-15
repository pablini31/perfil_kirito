import 'package:flutter/material.dart';
import 'package:kirito/src/core/theme/app_theme.dart';
import 'package:kirito/src/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:kirito/src/features/profile/presentation/widgets/stats_row.dart';
import 'package:kirito/src/features/profile/presentation/widgets/user_info_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Implement menu functionality
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Card(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Theme.of(context).cardColor,
                    Theme.of(context).cardColor.withOpacity(0.8),
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const ProfileAvatar(),
                    AppSpacing.verticalSpacingM,
                    const UserInfoSection(),
                    AppSpacing.verticalSpacingL,
                    const StatsRow(),
                    AppSpacing.verticalSpacingL,
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Follow'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}