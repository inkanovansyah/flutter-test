import 'package:equatable/equatable.dart';

/// Model standar untuk menampung error dari API.
/// Dipakai agar semua response error (code, message, success)
/// bisa diparse dalam satu format yang konsisten.
/// Berguna untuk Repository dan BLoC saat menangani error.
class ErrorMessageModel extends Equatable {
  final int statusCode;
  final String statusMessage;
  final bool success;

  const ErrorMessageModel({
    required this.statusCode,
    required this.statusMessage,
    required this.success,
  });

  factory ErrorMessageModel.fromJson(Map<String, dynamic> json) {
    return ErrorMessageModel(
      statusCode: json["status_code"] ?? json["code"] ?? 500,
      statusMessage:
          json["status_message"] ?? json["message"] ?? "Unknown error",
      success: json["success"] ?? false,
    );
  }

  @override
  List<Object?> get props => [
        statusCode,
        statusMessage,
        success,
      ];
}
