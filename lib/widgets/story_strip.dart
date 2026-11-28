import 'package:flutter/material.dart';

import '../models/memory_post.dart';
import '../pages/story_view_page.dart';
import '../theme/app_colors.dart';

class StoryStrip extends StatelessWidget {
  const StoryStrip({super.key, required this.memories});

  final List<MemoryPost> memories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 116,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
        scrollDirection: Axis.horizontal,
        itemCount: memories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) =>
            _StoryBubble(memories: memories, index: index),
      ),
    );
  }
}

class _StoryBubble extends StatelessWidget {
  const _StoryBubble({required this.memories, required this.index});

  final List<MemoryPost> memories;
  final int index;

  MemoryPost get memory => memories[index];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(46),
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 380),
            reverseTransitionDuration: const Duration(milliseconds: 260),
            pageBuilder: (_, animation, __) => FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: StoryViewPage(memories: memories, initialIndex: index),
            ),
          ),
        );
      },
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.highlight,
                    AppColors.accent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.16),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                child: Hero(
                  tag: 'story-$index-${memory.imagePath}',
                  child: CircleAvatar(
                    radius: 31,
                    backgroundImage: AssetImage(memory.imagePath),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              memory.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
