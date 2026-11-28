import 'package:flutter/material.dart';

import '../models/memory_post.dart';
import '../theme/app_colors.dart';
import '../widgets/memory_post_card.dart';

class MemoryDetailPage extends StatelessWidget {
  const MemoryDetailPage({super.key, required this.memory});

  final MemoryPost memory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        surfaceTintColor: Colors.transparent,
        title: const Text('Lembrança'),
        leading: IconButton(
          tooltip: 'Voltar à linha do tempo',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: memory.isVideo
                ? SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: MemoryPostCard(memory: memory, showActions: false),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Image.asset(
                            memory.imagePath,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          memory.date,
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (memory.title.isNotEmpty) ...[
                          const SizedBox(height: 7),
                          Text(
                            memory.title,
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        Text(
                          memory.description,
                          style: const TextStyle(
                            color: AppColors.mutedText,
                            height: 1.55,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
