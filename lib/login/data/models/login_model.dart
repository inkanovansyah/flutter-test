import 'package:apps/login/domain/entities/login_entity.dart';

class LoginResponse {
  final String message;
  final User user;
  final String token;

  LoginResponse({
    required this.message,
    required this.user,
    required this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'] ?? '',
      user: User.fromJson(json['user']),
      token: json['token'] ?? '',
    );
  }

  // 🔥 Tambahkan ini
  LoginEntity toEntity() {
    return LoginEntity(
      message: message,
      user: user.toEntity(),
      token: token,
    );
  }
}

class User {
  final int id;
  final String email;
  final String name;
  final String createdAt;
  final String updatedAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  // 🔥 Tambahkan ini
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      name: name,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
