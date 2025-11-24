import 'package:apps/home/data/datasource/home_remote_data_source.dart';
import 'package:apps/home/data/repository/home_repository_impl.dart';
import 'package:apps/home/domain/repository/home_repository.dart';
import 'package:apps/home/domain/usecases/get_all_product.dart';
import 'package:apps/home/presentation/controllers/detail_bloc/detail_product_bloc.dart';
import 'package:apps/home/presentation/controllers/list_bloc/list_product_bloc.dart';
import 'package:apps/login/data/datasource/login_remote_data_source.dart';
import 'package:apps/login/data/repository/login_repository_impl.dart';
import 'package:apps/login/domain/repository/login_repository.dart';
import 'package:apps/login/domain/usecases/login_usecase.dart';
import 'package:apps/login/presentation/controllers/login_auth_bloc/login_auth_bloc_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

class ServiceLocator {
  static void init() {
    // Data source
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
    );
    // Repository
    sl.registerLazySingleton<LoginRepository>(
      () => LoginRepositoryImpl(sl()),
    );

    // UseCase
    sl.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(sl()),
    );

    // Bloc
    sl.registerFactory<LoginAuthBloc>(
      () => LoginAuthBloc(sl()),
    );
    // Data source list
    sl.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(),
    );
    // Repository list
    sl.registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(sl()),
    );
    // UseCase list
    sl.registerLazySingleton<GetAllProductsUseCase>(
      () => GetAllProductsUseCase(sl()),
    );
    // Bloc list
    sl.registerFactory<ListProductBloc>(
      () => ListProductBloc(sl()),
    );
    // bloc detail
    sl.registerFactory<DetailProductBloc>(
      () => DetailProductBloc(sl()),
    );
    // usecase detail
    sl.registerLazySingleton<GetProductDetailUseCase>(
      () => GetProductDetailUseCase(sl()),
    );
  }
}
