import 'dart:async';

import 'package:apps/core/utils/enums.dart';
import 'package:apps/login/domain/entities/login_params.dart';
import 'package:apps/login/domain/usecases/login_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_auth_bloc_event.dart';
import 'login_auth_bloc_state.dart';

class LoginAuthBloc extends Bloc<LoginAuthEvent, LoginAuthState> {
  final LoginUseCase loginUseCase;

  LoginAuthBloc(this.loginUseCase) : super(LoginAuthState.initial()) {
    on<LoginRequestedEvent>(_loginUser);
  }

  Future<void> _loginUser(
      LoginRequestedEvent event, Emitter<LoginAuthState> emit) async {
    emit(state.copyWith(status: RequestStatus.loading));

    final result = await loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: RequestStatus.error,
          message: failure.message,
        ),
      ),
      (loginData) => emit(
        state.copyWith(
          status: RequestStatus.loaded,
          message: loginData.message,
          user: loginData.user,
          token: loginData.token,
        ),
      ),
    );
  }
}
