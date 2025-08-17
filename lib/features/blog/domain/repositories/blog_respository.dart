import 'dart:io';

import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/features/blog/domain/entity/blog.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class BlogRespository {
  Future<Either<Failures, Blog>> uploadBlog({
    required File image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  });

  Future<Either<Failures,List<Blog>>> getAllBlogs();
}
