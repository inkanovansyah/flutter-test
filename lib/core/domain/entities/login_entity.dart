import 'package:equatable/equatable.dart';

/// Entity utama untuk response login.
/// Menyimpan pesan login, data user, dan token autentikasi.
/// Digunakan pada domain layer agar lebih bersih dan terstruktur.
class LoginEntity extends Equatable {
  final String message;
  final UserEntity user;
  final String token;

  const LoginEntity({
    required this.message,
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [message, user, token];
}

class UserEntity extends Equatable {
  final int id;
  final String email;
  final String name;
  final String createdAt;
  final String updatedAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        createdAt,
        updatedAt,
      ];
}
