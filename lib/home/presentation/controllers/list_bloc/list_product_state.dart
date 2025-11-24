import 'package:apps/home/domain/entities/home_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ListProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ListProductInitial extends ListProductState {}

class ListProductLoading extends ListProductState {}

class ListProductLoaded extends ListProductState {
  final List<ProductEntity> products;

  ListProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class ListProductError extends ListProductState {
  final String message;

  ListProductError(this.message);

  @override
  List<Object?> get props => [message];
}
