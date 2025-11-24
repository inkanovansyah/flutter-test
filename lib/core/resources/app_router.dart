import 'package:apps/core/presentation/pages/main_page.dart';
import 'package:apps/core/presentation/pages/splash_page.dart';
import 'package:apps/core/resources/app_routes.dart';
import 'package:apps/home/presentation/views/home_details_view.dart';
import 'package:apps/home/presentation/views/home_view.dart';
import 'package:apps/login/presentation/views/login_page.dart';
import 'package:go_router/go_router.dart';

const String splashScreenPaths = '/splashScreen';
const String authPaths = '/authPaths';
const String homeappsPaths = '/home';
const String detailProductPaths = '/productDetail/:id';
//

class AppRouter {
  GoRouter router = GoRouter(
    initialLocation: splashScreenPaths,
    routes: [
      // ROOT — wajib ada!
      GoRoute(
        path: '/',
        redirect: (_, __) => splashScreenPaths,
      ),
      // ---------------------------
      // 1. Splash Screen (FULL PAGE)
      // ---------------------------
      GoRoute(
        path: splashScreenPaths,
        name: AppRoutes.splashScreenRoute,
        builder: (context, state) => const SplashPage(),
      ),

      // ---------------------------
      // 2. Login Page (FULL PAGE)
      // ---------------------------
      GoRoute(
        path: authPaths,
        name: AppRoutes.loginRoute,
        builder: (context, state) => const LoginPage(),
      ),
      // ---------------------------
      // 3. home Page (FULL PAGE)
      // ---------------------------
      ShellRoute(
        builder: (context, state, child) => MainPage(child: child),
        routes: [
          GoRoute(
            path: homeappsPaths,
            name: AppRoutes.homeRoute,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ViewHome(),
            ),
          ),
          // ===================================
          // 👉 DETAIL PRODUK
          // ===================================
          GoRoute(
            path: detailProductPaths, // '/productDetail/:id'
            name: AppRoutes.detailProductPaths,
            pageBuilder: (context, state) {
              final id = int.parse(state.params['id']!);

              return NoTransitionPage(
                child: HomeDetailsView(id: id),
              );
            },
          ),
        ],
      )
    ],
  );
}
