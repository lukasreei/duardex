import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/memories.dart';
import '../theme/app_colors.dart';
import '../widgets/responsive_content.dart';

const _rose = Color(0xFFEFA3C2);
const _cream = Color(0xFFFFFDF9);
const _butter = Color(0xFFFFE28A);
const _deepRose = Color(0xFFD96B99);
const _paleRose = Color(0xFFFCEEF4);
const _ink = Color(0xFF57444A);
const _paperEdge = Color(0xFFECE1D9);

class LetterPage extends StatefulWidget {
  const LetterPage({super.key});

  @override
  State<LetterPage> createState() => _LetterPageState();
}

class _LetterPageState extends State<LetterPage>
    with SingleTickerProviderStateMixin {
  final _scrollController = ScrollController();
  late final AnimationController _openingController;
  int _selectedLetter = 0;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _openingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    );
  }

  @override
  void dispose() {
    _openingController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _selectLetter(int index) {
    if (_selectedLetter == index && !_isOpen) return;
    setState(() {
      _selectedLetter = index;
      _isOpen = false;
    });
    _openingController.value = 0;
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  Future<void> _openLetter() async {
    if (_openingController.isAnimating || _isOpen) return;
    await _openingController.forward();
    if (!mounted) return;
    setState(() => _isOpen = true);
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  void _closeLetter() {
    setState(() => _isOpen = false);
    _openingController.reverse();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ResponsiveContent(
        maxWidth: 720,
        child: CustomScrollView(
          controller: _scrollController,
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
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 40),
              sliver: SliverToBoxAdapter(
                child: Column(
                  children: [
                    _LetterSelector(
                      selectedLetter: _selectedLetter,
                      onSelected: _selectLetter,
                    ),
                    const SizedBox(height: 20),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 420),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.025),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: _isOpen
                          ? _OpenedLetter(
                              key: ValueKey('letter-$_selectedLetter'),
                              index: _selectedLetter,
                              onClose: _closeLetter,
                            )
                          : _EnvelopeScene(
                              key: ValueKey('envelope-$_selectedLetter'),
                              index: _selectedLetter,
                              animation: _openingController,
                              onTap: _openLetter,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LetterSelector extends StatelessWidget {
  const _LetterSelector({
    required this.selectedLetter,
    required this.onSelected,
  });

  final int selectedLetter;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: _paleRose.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _rose.withValues(alpha: 0.32)),
      ),
      child: Row(
        children: [
          for (var index = 0; index < 3; index++)
            Expanded(
              child: Semantics(
                button: true,
                selected: selectedLetter == index,
                child: InkWell(
                  borderRadius: BorderRadius.circular(13),
                  onTap: () => onSelected(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 2,
                    ),
                    decoration: BoxDecoration(
                      color: selectedLetter == index
                          ? _cream
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Text(
                      'Carta ${index + 1}',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                        color: selectedLetter == index
                            ? _deepRose
                            : _ink.withValues(alpha: 0.72),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EnvelopeScene extends StatelessWidget {
  const _EnvelopeScene({
    super.key,
    required this.index,
    required this.animation,
    required this.onTap,
  });

  final int index;
  final Animation<double> animation;
  final VoidCallback onTap;

  static const _captions = [
    'Uma lembrança guardada para você',
    'Uma carta para ler com calma',
    'Um carinho em forma de carta',
  ];

  @override
  Widget build(BuildContext context) {
    final palette = _LetterPalette.forIndex(index);
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 26),
      child: Column(
        children: [
          Text(
            'CARTA ${index + 1}',
            style: const TextStyle(
              color: _deepRose,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.2,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            _captions[index],
            textAlign: TextAlign.center,
            style: TextStyle(color: _ink.withValues(alpha: 0.72), fontSize: 14),
          ),
          const SizedBox(height: 22),
          GestureDetector(
            onTap: onTap,
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, _) => _EnvelopeIllustration(
                progress: animation.value,
                palette: palette,
              ),
            ),
          ),
          const SizedBox(height: 15),
          AnimatedBuilder(
            animation: animation,
            builder: (context, _) => Opacity(
              opacity: 1 - (animation.value * 0.65),
              child: const Text(
                'Toque no envelope para abrir',
                style: TextStyle(color: Color(0xFF9B858D), fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EnvelopeIllustration extends StatelessWidget {
  const _EnvelopeIllustration({required this.progress, required this.palette});

  final double progress;
  final _LetterPalette palette;

  @override
  Widget build(BuildContext context) {
    final flapProgress = Curves.easeInOutCubic.transform(
      (progress / 0.62).clamp(0, 1).toDouble(),
    );
    final paperProgress = Curves.easeOutCubic.transform(
      ((progress - 0.08) / 0.82).clamp(0, 1).toDouble(),
    );
    final sealOpacity =
        (1 - Curves.easeIn.transform((progress / 0.25).clamp(0, 1).toDouble()))
            .clamp(0, 1)
            .toDouble();
    return SizedBox(
      width: math.min(MediaQuery.sizeOf(context).width - 56, 390),
      height: 238,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 12 + 102 * paperProgress,
            child: Transform.scale(
              scale: 0.86 + 0.14 * paperProgress,
              child: Opacity(
                opacity: paperProgress,
                child: Container(
                  width: math.min(MediaQuery.sizeOf(context).width - 100, 310),
                  height: 190,
                  decoration: BoxDecoration(
                    color: _cream,
                    border: Border.all(color: _paperEdge),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 14,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.auto_awesome, color: _butter, size: 24),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            child: Container(
              width: double.infinity,
              constraints: BoxConstraints(
                maxWidth: math.min(MediaQuery.sizeOf(context).width - 56, 390),
              ),
              height: 148,
              decoration: BoxDecoration(
                color: palette.envelope,
                border: Border.all(color: _rose.withValues(alpha: 0.38)),
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            child: SizedBox(
              width: math.min(MediaQuery.sizeOf(context).width - 56, 390),
              height: 148,
              child: CustomPaint(
                painter: _EnvelopeWingsPainter(color: palette.envelopeDark),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            child: Transform(
              alignment: Alignment.topCenter,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateX(math.pi * flapProgress),
              child: ClipPath(
                clipper: _FlapClipper(),
                child: Container(
                  width: math.min(MediaQuery.sizeOf(context).width - 56, 390),
                  height: 76,
                  color: palette.flap,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 66,
            child: Opacity(
              opacity: sealOpacity,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _deepRose,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _cream.withValues(alpha: 0.8),
                    width: 2,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1AD96B99),
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: _cream,
                  size: 21,
                ),
              ),
            ),
          ),
          Positioned(
            top: 18,
            left: 25,
            child: _Sparkle(color: _butter, size: 14),
          ),
          Positioned(
            top: 8,
            right: 30,
            child: _Sparkle(color: _rose, size: 10),
          ),
          Positioned(
            top: 74,
            right: 10,
            child: _Sparkle(color: _butter, size: 12),
          ),
        ],
      ),
    );
  }
}

class _EnvelopeWingsPainter extends CustomPainter {
  const _EnvelopeWingsPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height * 0.67)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _EnvelopeWingsPainter oldDelegate) =>
      color != oldDelegate.color;
}

class _FlapClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width / 2, size.height)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _Sparkle extends StatelessWidget {
  const _Sparkle({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Icon(
    Icons.auto_awesome,
    color: color.withValues(alpha: 0.82),
    size: size,
  );
}

class _OpenedLetter extends StatelessWidget {
  const _OpenedLetter({super.key, required this.index, required this.onClose});

  final int index;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final palette = _LetterPalette.forIndex(index);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded, size: 18),
            label: const Text('Fechar carta'),
            style: TextButton.styleFrom(foregroundColor: _deepRose),
          ),
        ),
        _PaperLetter(index: index, palette: palette),
      ],
    );
  }
}

class _PaperLetter extends StatelessWidget {
  const _PaperLetter({required this.index, required this.palette});

  final int index;
  final _LetterPalette palette;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 380;
    final padding = compact ? 22.0 : 34.0;
    final title = index == 0
        ? 'Para Você,'
        : index == 1
        ? 'Carta 2 ❤️'
        : 'Carta 3';
    final paragraphs = _paragraphsFor(index);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        padding,
        compact ? 27 : 34,
        padding,
        compact ? 28 : 36,
      ),
      decoration: BoxDecoration(
        color: _cream,
        border: Border.all(color: _paperEdge),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 20,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Divider(color: _rose.withValues(alpha: 0.34))),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(palette.ornament, color: palette.detail, size: 16),
              ),
              Expanded(child: Divider(color: _rose.withValues(alpha: 0.34))),
            ],
          ),
          const SizedBox(height: 26),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'serif',
              fontWeight: FontWeight.w600,
              fontSize: 27,
              height: 1.15,
              color: _deepRose,
            ),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < paragraphs.length; i++) ...[
            Text(
              paragraphs[i],
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 17,
                height: 1.82,
                letterSpacing: 0.08,
                color: _ink,
              ),
            ),
            if (i < paragraphs.length - 1) const SizedBox(height: 19),
          ],
          if (index == 1) ...[
            const SizedBox(height: 33),
            _AnimatedSignature(
              text: '— Sailor Moon 🌙',
              detail: palette.detail,
            ),
          ],
          const SizedBox(height: 34),
          Center(
            child: Icon(
              palette.ornament,
              size: 16,
              color: palette.detail.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _paragraphsFor(int index) {
    if (index == 0) {
      return loveLetter.trim().split(RegExp(r'\n\s*\n'));
    }
    if (index == 1) return loveLetter2Paragraphs;
    return loveLetter3Paragraphs;
  }
}

class _AnimatedSignature extends StatefulWidget {
  const _AnimatedSignature({required this.text, required this.detail});
  final String text;
  final Color detail;

  @override
  State<_AnimatedSignature> createState() => _AnimatedSignatureState();
}

class _AnimatedSignatureState extends State<_AnimatedSignature>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    child: SlideTransition(
      position: Tween<Offset>(begin: const Offset(0.04, 0.08), end: Offset.zero)
          .animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
          ),
      child: Align(
        alignment: Alignment.centerRight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(Icons.auto_awesome, color: widget.detail, size: 14),
            const SizedBox(height: 6),
            Text(
              widget.text,
              textAlign: TextAlign.right,
              softWrap: true,
              style: TextStyle(
                fontFamily: 'cursive',
                fontSize: 20,
                color: _deepRose.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _LetterPalette {
  const _LetterPalette({
    required this.envelope,
    required this.envelopeDark,
    required this.flap,
    required this.detail,
    required this.ornament,
  });

  final Color envelope;
  final Color envelopeDark;
  final Color flap;
  final Color detail;
  final IconData ornament;

  static _LetterPalette forIndex(int index) {
    switch (index) {
      case 0:
        return const _LetterPalette(
          envelope: Color(0xFFFFF7F5),
          envelopeDark: Color(0xFFF6E5E2),
          flap: Color(0xFFFFF1ED),
          detail: _butter,
          ornament: Icons.auto_awesome,
        );
      case 1:
        return const _LetterPalette(
          envelope: Color(0xFFFFF8FA),
          envelopeDark: Color(0xFFF3E3E8),
          flap: Color(0xFFFFF1F5),
          detail: _deepRose,
          ornament: Icons.spa_outlined,
        );
      default:
        return const _LetterPalette(
          envelope: Color(0xFFFFF8F1),
          envelopeDark: Color(0xFFF6E8D8),
          flap: Color(0xFFFFF2E4),
          detail: _butter,
          ornament: Icons.favorite_border_rounded,
        );
    }
  }
}
