import 'package:apps/core/domain/usecase/base_use_case.dart';
import 'package:apps/home/domain/usecases/get_all_product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'list_product_event.dart';
import 'list_product_state.dart';

class ListProductBloc extends Bloc<ListProductEvent, ListProductState> {
  final GetAllProductsUseCase getAllProductsUseCase;

  ListProductBloc(this.getAllProductsUseCase) : super(ListProductInitial()) {
    on<GetAllProductsEvent>((event, emit) async {
      emit(ListProductLoading());

      final result = await getAllProductsUseCase(const NoParameters());

      result.fold(
        (failure) {
          emit(ListProductError(failure.message));
        },
        (products) {
          emit(ListProductLoaded(products));
        },
      );
    });
  }
}
