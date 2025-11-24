import 'package:apps/core/data/error/exceptions.dart';
import 'package:apps/core/data/error/failure.dart';
import 'package:apps/login/data/datasource/login_remote_data_source.dart';
import 'package:apps/login/data/models/login_model.dart';
import 'package:apps/login/domain/repository/login_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class LoginRepositoryImpl extends LoginRepository {
  final AuthRemoteDataSource remoteDataSource;

  LoginRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, LoginResponse>> login(
      String email, String password) async {
    try {
      final result = await remoteDataSource.login(
        email: email,
        password: password,
      );

      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(
        failure.errorMessageModel.statusMessage,
      ));
    } on DioException catch (failure) {
      return Left(ServerFailure(
        failure.message ?? "Unknown network error",
      ));
    }
  }
}
