import 'package:apps/home/domain/entities/home_entity.dart';
import 'package:equatable/equatable.dart';

abstract class DetailProductState extends Equatable {
  const DetailProductState();

  @override
  List<Object?> get props => [];
}

class DetailProductInitial extends DetailProductState {}

class DetailProductLoading extends DetailProductState {}

class DetailProductLoaded extends DetailProductState {
  final ProductEntity product;
  const DetailProductLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class DetailProductError extends DetailProductState {
  final String message;

  const DetailProductError(this.message);

  @override
  List<Object?> get props => [message];
}
