import 'package:flutter/material.dart';

import '../data/memories.dart';
import '../theme/app_colors.dart';
import '../widgets/timeline_memory_card.dart';
import '../widgets/responsive_content.dart';

class TimelinePage extends StatelessWidget {
  const TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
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
              sliver: SliverList.builder(
                itemCount: memories.length,
                itemBuilder: (context, index) {
                  return TimelineMemoryCard(
                    memory: memories[index],
                    isFirst: index == 0,
                    isLast: index == memories.length - 1,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
