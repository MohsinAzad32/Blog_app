import 'package:blog_app/core/errors/failures.dart';
import 'package:blog_app/core/entities/user.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failures, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failures, User>> logInWithEmailPassword({
    required String email,
    required String password,
  });

  Future<Either<Failures, User>> getCurrentUser();
}
