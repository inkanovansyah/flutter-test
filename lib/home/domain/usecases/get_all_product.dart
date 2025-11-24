import 'package:apps/core/data/error/failure.dart';
import 'package:apps/core/domain/usecase/base_use_case.dart';
import 'package:apps/home/domain/entities/home_entity.dart';
import 'package:apps/home/domain/repository/home_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllProductsUseCase
    extends BaseUseCase<List<ProductEntity>, NoParameters> {
  final HomeRepository repository;

  GetAllProductsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParameters parameters) {
    return repository.getAllProducts();
  }
}

class GetProductDetailUseCase extends BaseUseCase<ProductEntity, int> {
  final HomeRepository repository;

  GetProductDetailUseCase(this.repository);

  @override
  Future<Either<Failure, ProductEntity>> call(int id) {
    return repository.getProductDetail(id);
  }
}
