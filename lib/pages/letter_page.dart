import 'package:flutter/material.dart';

import '../data/memories.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_content.dart';

class LetterPage extends StatefulWidget {
  const LetterPage({super.key});

  @override
  State<LetterPage> createState() => _LetterPageState();
}

class _LetterPageState extends State<LetterPage> {
  int _selectedLetter = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ResponsiveContent(
        maxWidth: 720,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverAppBar(pinned: true, title: Text('Carta')),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 40),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(
                    MediaQuery.sizeOf(context).width < 360 ? 18 : 24,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1AD8A7B1),
                        blurRadius: 26,
                        offset: Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SegmentedButton<int>(
                        segments: const [
                          ButtonSegment<int>(value: 0, label: Text('Carta 1')),
                          ButtonSegment<int>(value: 1, label: Text('Carta 2')),
                        ],
                        selected: {_selectedLetter},
                        onSelectionChanged: (selection) {
                          setState(() => _selectedLetter = selection.first);
                        },
                      ),
                      const SizedBox(height: 18),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 320),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        child: KeyedSubtree(
                          key: ValueKey(_selectedLetter),
                          child: _selectedLetter == 0
                              ? _LetterOneContent()
                              : const _LetterTwoContent(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LetterOneContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Para Você,',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          loveLetter,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.text,
            fontSize: 18,
            height: 1.65,
          ),
        ),
      ],
    );
  }
}

class _LetterTwoContent extends StatelessWidget {
  const _LetterTwoContent();

  @override
  Widget build(BuildContext context) {
    final paragraphStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: AppColors.text,
      fontSize: 18,
      height: 1.65,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Carta 2 ️',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 18),
        for (var index = 0; index < loveLetter2Paragraphs.length; index++) ...[
          Text(loveLetter2Paragraphs[index], style: paragraphStyle),
          if (index != loveLetter2Paragraphs.length - 1)
            const SizedBox(height: 18),
        ],
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '— Sailor Moon 🌙',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
