import 'package:apps/core/data/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

/// Base class untuk semua use case di domain layer.
/// Membungkus eksekusi logic menjadi satu fungsi `call()`
/// yang mengembalikan Either<Failure, T>.
///
/// T = tipe data keberhasilan (success).
/// P = tipe parameter yang dibutuhkan usecase.
abstract class BaseUseCase<T, P> {
  Future<Either<Failure, T>> call(P p);
}

/// Digunakan ketika usecase tidak membutuhkan parameter apa pun.
/// Contoh: GetUserProfile tanpa input.
class NoParameters extends Equatable {
  const NoParameters();
  @override
  List<Object?> get props => [];
}
