import 'package:apps/core/data/error/exceptions.dart';
import 'package:apps/core/data/network/api_constants.dart';
import 'package:apps/core/data/network/error_message_model.dart';
import 'package:apps/login/data/models/login_model.dart';
import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login({
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await Dio().post(
        ApiConstants.loginPath,
        data: {
          "email": email,
          "password": password,
        },
      );

      if (response.statusCode == 200) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(response.data),
        );
      }
    } catch (e) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel(
          statusCode: 500,
          statusMessage: e.toString(),
          success: true, // ✅ tambahkan ini
        ),
      );
    }
  }
}
