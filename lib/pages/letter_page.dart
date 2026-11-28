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
            const SliverAppBar(
              pinned: true,
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,
              scrolledUnderElevation: 0,
              titleSpacing: 18,
              title: Text(
                'Carta',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 40),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(
                    MediaQuery.sizeOf(context).width < 360 ? 16 : 22,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.paperBorder),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x08000000),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.paperBorder,
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              '✦',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.paperBorder,
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: AppColors.paperBorder),
                            bottom: BorderSide(color: AppColors.paperBorder),
                          ),
                        ),
                        child: SegmentedButton<int>(
                          style: ButtonStyle(
                            side: const WidgetStatePropertyAll(
                              BorderSide(color: Colors.transparent),
                            ),
                            foregroundColor: WidgetStateProperty.resolveWith(
                              (states) => states.contains(WidgetState.selected)
                                  ? AppColors.primaryDark
                                  : AppColors.secondary,
                            ),
                            backgroundColor: WidgetStateProperty.resolveWith(
                              (states) => states.contains(WidgetState.selected)
                                  ? AppColors.highlight
                                  : Colors.transparent,
                            ),
                            padding: const WidgetStatePropertyAll(
                              EdgeInsets.symmetric(vertical: 12),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          segments: const [
                            ButtonSegment<int>(
                              value: 0,
                              label: Text('Carta 1'),
                            ),
                            ButtonSegment<int>(
                              value: 1,
                              label: Text('Carta 2'),
                            ),
                            ButtonSegment<int>(
                              value: 2,
                              label: Text('Carta 3'),
                            ),
                          ],
                          selected: {_selectedLetter},
                          onSelectionChanged: (selection) {
                            setState(() => _selectedLetter = selection.first);
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 320),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        child: KeyedSubtree(
                          key: ValueKey(_selectedLetter),
                          child: _selectedLetter == 0
                              ? _LetterOneContent()
                              : _selectedLetter == 1
                              ? const _LetterTwoContent()
                              : const _LetterThreeContent(),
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
            fontFamily: 'serif',
            fontWeight: FontWeight.w700,
            fontSize: 30,
            height: 1.1,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 12),
        Container(width: 52, height: 2, color: AppColors.primary),
        const SizedBox(height: 20),
        Text(
          loveLetter,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.text,
            fontFamily: 'serif',
            fontSize: 17,
            height: 1.75,
            letterSpacing: 0.1,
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
      fontFamily: 'serif',
      fontSize: 17,
      height: 1.75,
      letterSpacing: 0.1,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Carta 2 ️',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontFamily: 'serif',
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: AppColors.primaryDark,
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

class _LetterThreeContent extends StatelessWidget {
  const _LetterThreeContent();

  @override
  Widget build(BuildContext context) {
    final paragraphStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: AppColors.text,
      fontFamily: 'serif',
      fontSize: 17,
      height: 1.75,
      letterSpacing: 0.1,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Carta 3',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontFamily: 'serif',
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 12),
        Container(width: 52, height: 2, color: AppColors.primary),
        const SizedBox(height: 20),
        for (var index = 0; index < loveLetter3Paragraphs.length; index++) ...[
          Text(loveLetter3Paragraphs[index], style: paragraphStyle),
          if (index != loveLetter3Paragraphs.length - 1)
            const SizedBox(height: 18),
        ],
      ],
    );
  }
}
