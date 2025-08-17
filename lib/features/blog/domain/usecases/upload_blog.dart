import 'dart:io';

import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/core/usecases/usecase.dart';
import 'package:blog_app/features/blog/domain/entity/blog.dart';
import 'package:blog_app/features/blog/domain/repositories/blog_respository.dart';
import 'package:fpdart/fpdart.dart';

class UploadBlog implements Usecase<Blog, UploadBlogParams> {
  final BlogRespository blogRespository;
  UploadBlog(this.blogRespository);
  @override
  Future<Either<Failures, Blog>> call(UploadBlogParams params) async {
    return await blogRespository.uploadBlog(
      image: params.image,
      title: params.title,
      content: params.content,
      posterId: params.posterId,
      topics: params.topics,
    );
  }
}

class UploadBlogParams {
  final String posterId;
  final String title;
  final String content;
  final File image;
  final List<String> topics;

  UploadBlogParams({
    required this.content,
    required this.image,
    required this.posterId,
    required this.title,
    required this.topics,
  });
}
