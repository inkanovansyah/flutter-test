import 'package:apps/home/domain/usecases/get_all_product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'detail_product_event.dart';
import 'detail_product_state.dart';

class DetailProductBloc extends Bloc<DetailProductEvent, DetailProductState> {
  final GetProductDetailUseCase getProductDetailUseCase;

  DetailProductBloc(this.getProductDetailUseCase)
      : super(DetailProductInitial()) {
    on<GetDetailProductEvent>((event, emit) async {
      emit(DetailProductLoading());

      final result = await getProductDetailUseCase(event.id);

      result.fold(
        (failure) {
          emit(DetailProductError(failure.message));
        },
        (product) {
          emit(DetailProductLoaded(product));
        },
      );
    });
  }
}
