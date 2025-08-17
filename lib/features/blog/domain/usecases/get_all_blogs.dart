import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/core/usecases/usecase.dart';
import 'package:blog_app/features/blog/domain/entity/blog.dart';
import 'package:blog_app/features/blog/domain/repositories/blog_respository.dart';
import 'package:fpdart/fpdart.dart';

class GetAllBlogs implements Usecase<List<Blog>, NoParams> {
  final BlogRespository blogRespository;
  GetAllBlogs(this.blogRespository);
  @override
  Future<Either<Failures, List<Blog>>> call(NoParams params) async {
    return await blogRespository.getAllBlogs();
  }
}
