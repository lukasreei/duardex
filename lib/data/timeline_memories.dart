import '../models/memory_post.dart';
import 'memories.dart';

/// Parses the Portuguese calendar dates used by the existing memory records.
/// Text such as "Nossa história" is intentionally treated as undated.
DateTime? parseMemoryDate(String value) {
  final match = RegExp(
    r'^\s*(\d{1,2})\s+de\s+([a-záéíóúãõç]+)\s+de\s+(\d{4})\s*$',
    caseSensitive: false,
  ).firstMatch(value);
  if (match == null) return null;

  const months = <String, int>{
    'janeiro': 1,
    'fevereiro': 2,
    'março': 3,
    'abril': 4,
    'maio': 5,
    'junho': 6,
    'julho': 7,
    'agosto': 8,
    'setembro': 9,
    'outubro': 10,
    'novembro': 11,
    'dezembro': 12,
  };
  final day = int.parse(match.group(1)!);
  final month = months[match.group(2)!.toLowerCase()];
  final year = int.parse(match.group(3)!);
  if (month == null || day < 1 || day > DateTime(year, month + 1, 0).day) {
    return null;
  }
  return DateTime(year, month, day);
}

/// Combines memory sources while keeping the first occurrence of each media.
List<MemoryPost> mergeMemories(Iterable<MemoryPost> collections) {
  final seenMedia = <String>{};
  return List<MemoryPost>.unmodifiable(
    collections.where((memory) {
      final mediaKey = memory.videoPath ?? memory.imagePath;
      return seenMedia.add(mediaKey);
    }),
  );
}

/// Timeline order is oldest first. Stable tie handling preserves source order
/// for records from the same day and leaves undated memories at the end.
List<MemoryPost> get timelineMemories {
  final combined = mergeMemories([...memories, ...videoMemories]);
  final indexed = combined.indexed.toList();
  indexed.sort((a, b) {
    final left = parseMemoryDate(a.$2.date);
    final right = parseMemoryDate(b.$2.date);
    if (left == null || right == null) {
      if (left == null && right == null) return a.$1.compareTo(b.$1);
      return left == null ? 1 : -1;
    }
    final byDate = left.compareTo(right);
    return byDate == 0 ? a.$1.compareTo(b.$1) : byDate;
  });
  return List<MemoryPost>.unmodifiable(indexed.map((entry) => entry.$2));
}

Map<String, List<MemoryPost>> get timelineMemoriesByYear {
  final groups = <String, List<MemoryPost>>{};
  for (final memory in timelineMemories) {
    final date = parseMemoryDate(memory.date);
    final year = date?.year.toString() ?? 'Sem data';
    groups.putIfAbsent(year, () => <MemoryPost>[]).add(memory);
  }
  return Map<String, List<MemoryPost>>.unmodifiable(
    groups.map(
      (year, items) => MapEntry(year, List<MemoryPost>.unmodifiable(items)),
    ),
  );
}
