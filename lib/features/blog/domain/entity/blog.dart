class Blog {
  final String id;
  final String posterId;
  final String title;
  final String content;
  final String imageUrl;
  final List<String> topics;
  final DateTime updatedAt;
  final String? posterName;

  Blog({
    required this.content,
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.topics,
    required this.updatedAt,
    required this.posterId,
    this.posterName,
  });
}
