import 'dart:io';

import 'package:blog_app/core/errors/exceptions.dart';
import 'package:blog_app/features/blog/data/model/blog_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class BlogRemoteDataSource {
  Future<BlogModel> uploadBlog(BlogModel blog);

  Future<String> uploadBlogImage({
    required File image,
    required BlogModel blogmodel,
  });

  Future<List<BlogModel>> getAllBlogs();
}

class BlogRemoteDataSourceImpl implements BlogRemoteDataSource {
  final SupabaseClient supabaseClient;
  BlogRemoteDataSourceImpl(this.supabaseClient);
  @override
  Future<BlogModel> uploadBlog(BlogModel blog) async {
    try {
      final blogData = await supabaseClient
          .from('blogs')
          .insert(blog.toJson())
          .select();

      return BlogModel.fromJson(blogData.first);
    } on PostgrestException catch (e) {
      throw ServerExceptions(message: e.message);
    } catch (e) {
      throw ServerExceptions(message: e.toString());
    }
  }

  @override
  Future<String> uploadBlogImage({
    required File image,
    required BlogModel blogmodel,
  }) async {
    try {
      await supabaseClient.storage
          .from('blog_images')
          .upload(blogmodel.id, image);

      return supabaseClient.storage
          .from('blog_images')
          .getPublicUrl(blogmodel.id);
    } on StorageException catch (e) {
      throw ServerExceptions(message: e.message);
    } catch (e) {
      throw ServerExceptions(message: e.toString());
    }
  }

  @override
  Future<List<BlogModel>> getAllBlogs() async {
    try {
      final blogsData = await supabaseClient
          .from('blogs')
          .select('*, profiles (name)');
      return blogsData
          .map(
            (blog) => BlogModel.fromJson(
              blog,
            ).copywith(posterName: blog['profiles']['name']),
          )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerExceptions(message: e.message);
    } catch (e) {
      throw ServerExceptions(message: e.toString());
    }
  }
}
