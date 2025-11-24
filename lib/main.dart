import 'package:apps/core/resources/app_router.dart';
import 'package:apps/core/resources/app_strings.dart';
import 'package:apps/core/resources/app_theme.dart';
import 'package:apps/core/services/service_locator.dart';
import 'package:apps/home/presentation/controllers/detail_bloc/detail_product_bloc.dart';
import 'package:apps/home/presentation/controllers/list_bloc/list_product_bloc.dart';
import 'package:apps/login/presentation/controllers/login_auth_bloc/login_auth_bloc_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Main entry point
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive (jika digunakan)
  // await Hive.initFlutter();
  // Hive.registerAdapter(MediaAdapter());
  // await Hive.openBox('items');

  // Initialize Service Locator
  ServiceLocator.init();

  runApp(const WalletApp());
}

/// Root Widget
class WalletApp extends StatelessWidget {
  const WalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Provide semua bloc di sini
        BlocProvider<LoginAuthBloc>(
          create: (context) => sl<LoginAuthBloc>(),
        ),
        // 🔥 Tambahkan ini supaya ListProductBloc aktif
        BlocProvider<ListProductBloc>(
          create: (context) => sl<ListProductBloc>(),
        ),
        BlocProvider<DetailProductBloc>(
          create: (context) => sl<DetailProductBloc>(),
        ),
        // Tambahkan bloc lainnya di sini...
        // BlocProvider<OtherBloc>(
        //   create: (context) => sl<OtherBloc>(),
        // ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: AppStrings.appTitle,
        theme: getApplicationTheme(),
        routerConfig: AppRouter().router,
        builder: (context, child) {
          return Stack(
            children: [
              child ?? const SizedBox.shrink(),
              // Global overlay widgets bisa ditambahkan di sini
            ],
          );
        },
      ),
    );
  }
}
