class Project {
  const Project({
    required this.title,
    required this.description,
    required this.imageUrls,
    required this.url,
    required this.techStack,
    required this.category,
  });

  final String title;
  final String description;
  final List<String> imageUrls;
  final String url;
  final List<String> techStack;
  final String category;

  String? get coverImageUrl => imageUrls.isEmpty ? null : imageUrls.first;

  bool get hasLink => url.isNotEmpty;
}
