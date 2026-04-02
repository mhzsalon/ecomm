import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/core/route/app_route_path.dart';
import 'package:ecomm/features/auth/presentation/screen/login_screen.dart';
import 'package:ecomm/features/auth/presentation/screen/register_screen.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:ecomm/features/products/presentation/screens/product_detail_screen.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:ecomm/features/shared/screens/home_tab_screen.dart';
import 'package:ecomm/features/shared/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutePath.splash,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutePath.splash,
        name: AppRouteName.splash,
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutePath.home,
        name: AppRouteName.home,
        builder: (BuildContext context, GoRouterState state) {
          return const HomeTabScreen();
        },
      ),
      GoRoute(
        path: AppRoutePath.login,
        name: AppRouteName.login,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginScreen();
        },
      ),
      GoRoute(
        path: AppRoutePath.register,
        name: AppRouteName.register,
        builder: (BuildContext context, GoRouterState state) {
          return const RegisterScreen();
        },
      ),
      GoRoute(
        path: AppRoutePath.productDetail,
        name: AppRouteName.productDetail,
        builder: (BuildContext context, GoRouterState state) {
          final product = state.extra;
          if (product is! ProductEntity) {
            return const _RouteErrorScreen(
              message: 'Product information is missing.',
            );
          }
          return ProductDetailScreen(product: product);
        },
      ),
      GoRoute(
        path: AppRoutePath.editProfile,
        name: AppRouteName.editProfile,
        builder: (BuildContext context, GoRouterState state) {
          final user = state.extra;
          if (user is! UserEntity) {
            return const _RouteErrorScreen(
              message: 'Profile information is missing.',
            );
          }
          return EditProfileScreen(user: user);
        },
      ),
    ],
  );
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            message,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
