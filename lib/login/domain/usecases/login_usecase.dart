// import 'package:apps/core/data/error/failure.dart';
// import 'package:apps/login/domain/entities/login_entity.dart';
// import 'package:apps/login/domain/repository/login_repository.dart';
// import 'package:dartz/dartz.dart';

// class LoginUseCase {
//   final LoginRepository repository;

//   LoginUseCase(this.repository);

//   Future<Either<Failure, LoginEntity>> call(
//     String email,
//     String password,
//   ) async {
//     final result = await repository.login(email, password);

//     return result.fold(
//       (failure) => Left(failure),
//       (response) => Right(response.toEntity()), // <-- mapping di sini
//     );
//   }
// }

import 'package:apps/core/data/error/failure.dart';
import 'package:apps/core/domain/usecase/base_use_case.dart';
import 'package:apps/login/domain/entities/login_entity.dart';
import 'package:apps/login/domain/entities/login_params.dart';
import 'package:apps/login/domain/repository/login_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUseCase implements BaseUseCase<LoginEntity, LoginParams> {
  final LoginRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Either<Failure, LoginEntity>> call(LoginParams params) async {
    final result = await repository.login(params.email, params.password);

    return result.fold(
      (failure) => Left(failure),
      (response) => Right(response.toEntity()),
    );
  }
}
