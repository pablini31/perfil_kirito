import 'package:flutter/material.dart';
import 'package:kirito/src/features/profile/presentation/widgets/stat_item.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: StatItem(
            label: 'Posts',
            value: '536',
          ),
        ),
        Expanded(
          child: StatItem(
            label: 'Followers',
            value: '5.8k',
          ),
        ),
        Expanded(
          child: StatItem(
            label: 'Following',
            value: '10',
          ),
        ),
      ],
    );
  }
}
