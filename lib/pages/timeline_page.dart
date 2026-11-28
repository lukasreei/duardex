import 'package:flutter/material.dart';

import '../data/timeline_memories.dart';
import '../theme/app_colors.dart';
import '../widgets/timeline_memory_card.dart';
import '../widgets/responsive_content.dart';

class TimelinePage extends StatelessWidget {
  const TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = timelineMemoriesByYear;
    final entries = <Widget>[];
    for (final group in groups.entries) {
      entries.add(_YearDivider(year: group.key));
      for (var index = 0; index < group.value.length; index++) {
        entries.add(
          TimelineMemoryCard(
            memory: group.value[index],
            isFirst: index == 0,
            isLast: index == group.value.length - 1,
          ),
        );
      }
    }

    return SafeArea(
      child: ResponsiveContent(
        maxWidth: 820,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverAppBar(
              pinned: true,
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              titleSpacing: 18,
              title: Text(
                'Linha do tempo',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(18, 14, 18, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cada capítulo importa',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Nossos instantes, na ordem em que ficaram.',
                      style: TextStyle(color: AppColors.mutedText, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
              sliver: SliverList(delegate: SliverChildListDelegate(entries)),
            ),
          ],
        ),
      ),
    );
  }
}

class _YearDivider extends StatelessWidget {
  const _YearDivider({required this.year});

  final String year;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(34, 18, 0, 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.paperBorder),
            ),
            child: Text(
              year,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontSize: 17,
                fontWeight: FontWeight.w900,
                letterSpacing: .3,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(child: Divider(color: AppColors.paperBorder)),
        ],
      ),
    );
  }
}
