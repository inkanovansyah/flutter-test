import 'package:apps/core/utils/enums.dart'; // Import RequestStatus
import 'package:equatable/equatable.dart';

class LoginAuthState extends Equatable {
  final RequestStatus status;
  final String? message;
  final dynamic user;
  final String? token;

  const LoginAuthState({
    required this.status,
    this.message,
    this.user,
    this.token,
  });

  // ✅ PERBAIKAN: Initial state harus idle/loaded, BUKAN loading
  factory LoginAuthState.initial() {
    return const LoginAuthState(
      status: RequestStatus.loaded, // ← UBAH dari loading ke loaded
      message: null,
      user: null,
      token: null,
    );
  }

  LoginAuthState copyWith({
    RequestStatus? status,
    String? message,
    dynamic user,
    String? token,
  }) {
    return LoginAuthState(
      status: status ?? this.status,
      message: message ?? this.message,
      user: user ?? this.user,
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [status, message, user, token];
}
