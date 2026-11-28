import 'package:flutter/material.dart';

import '../data/memories.dart';
import '../theme/app_colors.dart';
import '../widgets/luna_bottom_nav.dart';
import '../widgets/memory_post_card.dart';
import '../widgets/responsive_content.dart';
import '../widgets/story_strip.dart';
import 'letter_page.dart';
import 'memory_detail_page.dart';
import 'timeline_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [const _FeedPage(), const TimelinePage(), const LetterPage()];

    return LayoutBuilder(
      builder: (context, constraints) {
        final useRail = constraints.maxWidth >= 840;
        final page = AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: KeyedSubtree(
            key: ValueKey(_currentIndex),
            child: pages[_currentIndex],
          ),
        );

        return Scaffold(
          body: useRail
              ? Row(
                  children: [
                    SafeArea(
                      child: NavigationRail(
                        selectedIndex: _currentIndex,
                        onDestinationSelected: (index) =>
                            setState(() => _currentIndex = index),
                        labelType: NavigationRailLabelType.all,
                        backgroundColor: AppColors.surface,
                        indicatorColor: AppColors.highlight,
                        selectedIconTheme: const IconThemeData(
                          color: AppColors.primaryDark,
                        ),
                        selectedLabelTextStyle: const TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w800,
                        ),
                        destinations: const [
                          NavigationRailDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home_rounded),
                            label: Text('Início'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.timeline_outlined),
                            selectedIcon: Icon(Icons.timeline_rounded),
                            label: Text('Tempo'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.mail_outline_rounded),
                            selectedIcon: Icon(Icons.mail_rounded),
                            label: Text('Carta'),
                          ),
                        ],
                      ),
                    ),
                    const VerticalDivider(width: 1, color: AppColors.border),
                    Expanded(child: page),
                  ],
                )
              : page,
          bottomNavigationBar: useRail
              ? null
              : LunaBottomNav(
                  currentIndex: _currentIndex,
                  onChanged: (index) => setState(() => _currentIndex = index),
                ),
        );
      },
    );
  }
}

class _FeedPage extends StatelessWidget {
  const _FeedPage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ResponsiveContent(
        maxWidth: 640,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              toolbarHeight: 64,
              titleSpacing: 18,
              title: const Text(
                'LUNA',
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'sans-serif',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.2,
                  color: AppColors.text,
                ),
              ),
              actions: const [
                Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.highlight,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(9),
                      child: Icon(
                        Icons.favorite_rounded,
                        color: AppColors.primary,
                        size: 19,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SliverToBoxAdapter(child: StoryStrip(memories: memories)),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 28),
              sliver: SliverList.separated(
                itemCount: feedMemories.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  return TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: Duration(milliseconds: 360 + index * 80),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 18 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: MemoryPostCard(
                      memory: feedMemories[index],
                      onOpen: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => MemoryDetailPage(
                            memory: feedMemories[index],
                            memories: feedMemories,
                            initialIndex: index,
                          ),
                        ),
                      ),
                    ),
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
