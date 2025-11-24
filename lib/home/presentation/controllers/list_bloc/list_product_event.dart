import 'package:equatable/equatable.dart';

abstract class ListProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllProductsEvent extends ListProductEvent {}
