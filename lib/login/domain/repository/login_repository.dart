import 'package:apps/core/data/error/failure.dart';
import 'package:apps/login/data/models/login_model.dart';
import 'package:dartz/dartz.dart';

abstract class LoginRepository {
  Future<Either<Failure, LoginResponse>> login(
    String email,
    String password,
  );
}
