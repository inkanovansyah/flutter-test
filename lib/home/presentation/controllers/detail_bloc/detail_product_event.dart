import 'package:equatable/equatable.dart';

abstract class DetailProductEvent extends Equatable {
  const DetailProductEvent();

  @override
  List<Object?> get props => [];
}

class GetDetailProductEvent extends DetailProductEvent {
  final int id;

  const GetDetailProductEvent(this.id);

  @override
  List<Object?> get props => [id];
}
