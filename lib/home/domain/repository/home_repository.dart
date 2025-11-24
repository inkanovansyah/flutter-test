import 'package:apps/core/data/error/failure.dart';
import 'package:apps/home/domain/entities/home_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<ProductEntity>>> getAllProducts();
  Future<Either<Failure, ProductEntity>> getProductDetail(int id);
}
