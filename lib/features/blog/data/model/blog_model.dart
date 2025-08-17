import 'package:blog_app/features/blog/domain/entity/blog.dart';

class BlogModel extends Blog {
  BlogModel({
    required super.content,
    required super.id,
    required super.imageUrl,
    required super.title,
    required super.topics,
    required super.updatedAt,
    required super.posterId,
    super.posterName,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'id': id,
      'poster_id': posterId,
      'content': content,
      'image_url': imageUrl,
      'topics': topics,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory BlogModel.fromJson(Map<String, dynamic> map) {
    return BlogModel(
      content: map['content'],
      id: map['id'],
      imageUrl: map['image_url'],
      title: map['title'],
      topics: List<String>.from(map['topics'] ?? []),
      updatedAt: map['updated_at'] == null
          ? DateTime.now()
          : DateTime.parse(map['updated_at']),
      posterId: map['poster_id'],
    );
  }

  BlogModel copywith({
    String? title,
    String? id,
    String? content,
    String? imageUrl,
    List<String>? topics,
    DateTime? updatedAt,
    String? posterId,
    String? posterName,
  }) {
    return BlogModel(
      content: content ?? this.content,
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      topics: topics ?? this.topics,
      updatedAt: updatedAt ?? this.updatedAt,
      posterId: posterId ?? this.posterId,
      posterName: posterName ?? this.posterName,
    );
  }
}
