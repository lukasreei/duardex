class MemoryPost {
  const MemoryPost({
    required this.imagePath,
    required this.date,
    required this.title,
    required this.description,
    this.videoPath,
    this.audioPath,
    this.audioStart = Duration.zero,
    this.audioEnd,
  });

  final String imagePath;
  final String date;
  final String title;
  final String description;
  final String? videoPath;
  final String? audioPath;
  final Duration audioStart;
  final Duration? audioEnd;

  bool get isVideo => videoPath != null;
}
