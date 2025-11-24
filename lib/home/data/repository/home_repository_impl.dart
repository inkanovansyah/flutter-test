import 'package:apps/core/data/error/exceptions.dart';
import 'package:apps/core/data/error/failure.dart';
import 'package:apps/home/data/datasource/home_remote_data_source.dart';
import 'package:apps/home/domain/entities/home_entity.dart';
import 'package:apps/home/domain/repository/home_repository.dart';
import 'package:dartz/dartz.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remote;

  HomeRepositoryImpl(this.remote);

  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProducts() async {
    try {
      final result = await remote.getAllProducts();

      final entities = result
          .map((e) => ProductEntity(
                id: e.id,
                title: e.title,
                price: e.price,
                description: e.description,
                category: e.category,
                image: e.image,
              ))
          .toList();

      return Right(entities);
    } on ServerException catch (error) {
      return Left(ServerFailure(error.errorMessageModel.statusMessage));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductDetail(int id) async {
    try {
      final e = await remote.getDetailProduct(id);

      final entity = ProductEntity(
        id: e.id,
        title: e.title,
        price: e.price,
        description: e.description,
        category: e.category,
        image: e.image,
      );

      return Right(entity);
    } on ServerException catch (error) {
      return Left(ServerFailure(error.errorMessageModel.statusMessage));
    }
  }
}
