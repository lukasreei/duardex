import 'package:flutter/material.dart';

import '../models/memory_post.dart';
import '../data/timeline_memories.dart';
import '../theme/app_colors.dart';
import '../pages/memory_detail_page.dart';

class TimelineMemoryCard extends StatelessWidget {
  const TimelineMemoryCard({
    super.key,
    required this.memory,
    required this.isFirst,
    required this.isLast,
  });

  final MemoryPost memory;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (!isFirst)
          const Positioned(
            left: 17,
            top: 0,
            height: 22,
            child: VerticalDivider(
              width: 2,
              thickness: 2,
              color: AppColors.highlight,
            ),
          ),
        if (!isLast)
          const Positioned(
            left: 17,
            top: 35,
            bottom: 0,
            child: VerticalDivider(
              width: 2,
              thickness: 2,
              color: AppColors.highlight,
            ),
          ),
        Positioned(
          left: 11,
          top: 21,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.accent],
              ),
              border: Border.all(color: AppColors.background, width: 3),
            ),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(width: 34),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 390;
                    final image = Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            memory.coverImagePath,
                            width: compact ? double.infinity : 84,
                            height: compact ? 150 : 104,
                            fit: BoxFit.cover,
                          ),
                        ),
                        if (memory.isVideo)
                          const Positioned(
                            right: 8,
                            bottom: 8,
                            child: Icon(
                              Icons.play_circle_fill_rounded,
                              color: Colors.white,
                              size: 25,
                              shadows: [Shadow(blurRadius: 6)],
                            ),
                          ),
                      ],
                    );
                    final details = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          memory.date,
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          memory.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (memory.isSpecial)
                          const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.favorite_rounded,
                                  size: 13,
                                  color: AppColors.primary,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Especial',
                                  style: TextStyle(
                                    color: AppColors.primaryDark,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 7),
                        Text(
                          memory.description,
                          maxLines: compact ? 5 : 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: AppColors.mutedText),
                        ),
                      ],
                    );

                    return Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => Navigator.of(context).push(
                          PageRouteBuilder<void>(
                            pageBuilder: (_, animation, secondaryAnimation) =>
                                MemoryDetailPage(
                                  memory: memory,
                                  memories: timelineMemories,
                                  initialIndex: timelineMemories.indexOf(memory),
                                ),
                            transitionsBuilder:
                                (_, animation, secondaryAnimation, child) =>
                                    FadeTransition(
                                      opacity: animation,
                                      child: ScaleTransition(
                                        scale: Tween<double>(begin: .98, end: 1)
                                            .animate(
                                              CurvedAnimation(
                                                parent: animation,
                                                curve: Curves.easeOutCubic,
                                              ),
                                            ),
                                        child: child,
                                      ),
                                    ),
                          ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: compact
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    image,
                                    const SizedBox(height: 12),
                                    details,
                                  ],
                                )
                              : Row(
                                  children: [
                                    image,
                                    const SizedBox(width: 14),
                                    Expanded(child: details),
                                  ],
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
