import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/memory_post.dart';
import '../theme/app_colors.dart';

/// Immersive memory viewer. Swipe horizontally to move through the collection.
class MemoryDetailPage extends StatefulWidget {
  const MemoryDetailPage({
    super.key,
    required this.memory,
    this.memories,
    this.initialIndex = 0,
  });

  final MemoryPost memory;
  final List<MemoryPost>? memories;
  final int initialIndex;

  @override
  State<MemoryDetailPage> createState() => _MemoryDetailPageState();
}

class _MemoryDetailPageState extends State<MemoryDetailPage> {
  late final List<MemoryPost> _memories;
  late final PageController _pageController;
  late int _index;

  MemoryPost get _memory => _memories[_index];

  @override
  void initState() {
    super.initState();
    _memories = widget.memories ?? [widget.memory];
    _index = widget.initialIndex.clamp(0, _memories.length - 1);
    _pageController = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final memory = _memory;
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _memories.length,
            onPageChanged: (index) => setState(() => _index = index),
            itemBuilder: (context, index) {
              final item = _memories[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(item.coverImagePath, fit: BoxFit.cover),
                  if (item.isVideo)
                    _DetailVideo(path: item.videoPath!)
                  else
                    GestureDetector(
                      onTap: () => _openPhoto(item),
                      child: Hero(
                        tag: 'memory-${item.coverImagePath}-$index',
                        child: Image.asset(
                          item.coverImagePath,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x88000000), Colors.transparent, Color(0xDD000000)],
                  stops: [0, .36, 1],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 6, 16, 0),
                  child: Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: 'Voltar',
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0x66000000),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const Spacer(),
                      if (_memories.length > 1)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0x66000000),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            '${_index + 1} / ${_memories.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 30),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Column(
                      key: ValueKey('${memory.title}-$_index'),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calendar_month_rounded,
                                color: AppColors.highlight, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                memory.date,
                                style: const TextStyle(
                                  color: AppColors.highlight,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: .2,
                                ),
                              ),
                            ),
                            if (memory.isSpecial)
                              const _SpecialPill(),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          memory.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            height: 1.08,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          memory.description,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: .86),
                            height: 1.45,
                            fontSize: 15,
                          ),
                        ),
                        if (_memories.length > 1) ...[
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              const Icon(Icons.swipe_rounded,
                                  size: 17, color: Colors.white70),
                              const SizedBox(width: 7),
                              Text(
                                'Deslize para ver outras lembranças',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: .72),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_index > 0)
            Positioned(
              left: 4,
              top: 0,
              bottom: 0,
              child: Center(
                child: IconButton.filledTonal(
                  onPressed: () => _pageController.previousPage(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                  ),
                  tooltip: 'Lembrança anterior',
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0x55000000),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.chevron_left_rounded, size: 30),
                ),
              ),
            ),
          if (_index < _memories.length - 1)
            Positioned(
              right: 4,
              top: 0,
              bottom: 0,
              child: Center(
                child: IconButton.filledTonal(
                  onPressed: () => _pageController.nextPage(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                  ),
                  tooltip: 'Próxima lembrança',
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0x55000000),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.chevron_right_rounded, size: 30),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _openPhoto(MemoryPost memory) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        pageBuilder: (_, __, ___) => _PhotoViewer(
          path: memory.coverImagePath,
          heroTag: 'memory-${memory.coverImagePath}-$_index',
        ),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      ),
    );
  }
}

class _SpecialPill extends StatelessWidget {
  const _SpecialPill();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.favorite_rounded, color: Colors.white, size: 13),
        SizedBox(width: 5),
        Text('ESPECIAL', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
      ],
    ),
  );
}

class _PhotoViewer extends StatelessWidget {
  const _PhotoViewer({required this.path, required this.heroTag});

  final String path;
  final String heroTag;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    body: Stack(
      children: [
        Center(
          child: Hero(
            tag: heroTag,
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: Image.asset(path, fit: BoxFit.contain),
            ),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              tooltip: 'Fechar foto',
              icon: const Icon(Icons.close_rounded, color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
}

class _DetailVideo extends StatefulWidget {
  const _DetailVideo({required this.path});

  final String path;

  @override
  State<_DetailVideo> createState() => _DetailVideoState();
}

class _DetailVideoState extends State<_DetailVideo> {
  late final VideoPlayerController _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.path)
      ..initialize().then((_) {
        if (mounted) setState(() {});
      }).catchError((_) {
        if (mounted) setState(() => _failed = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return const Center(
        child: Icon(Icons.videocam_off_rounded, color: Colors.white70, size: 42),
      );
    }
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }
    return GestureDetector(
      onTap: () => setState(() {
        _controller.value.isPlaying ? _controller.pause() : _controller.play();
      }),
      child: Center(
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: Stack(
            alignment: Alignment.center,
            children: [
              VideoPlayer(_controller),
              if (!_controller.value.isPlaying)
                const Icon(Icons.play_circle_fill_rounded, color: Colors.white, size: 68),
            ],
          ),
        ),
      ),
    );
  }
}
