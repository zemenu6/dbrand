import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/shoe/shoe_bloc.dart';
import 'presentation/bloc/cart/cart_bloc.dart';
import 'presentation/bloc/order/order_bloc.dart';
import 'core/di/service_locator.dart';
import 'core/constants/app_constants.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/signup_screen.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/shoe/shoe_detail_screen.dart';
import 'presentation/screens/cart/cart_screen.dart';
import 'presentation/screens/order/order_list_screen.dart';
import 'presentation/screens/profile/profile_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(
            loginUseCase: sl(),
            signupUseCase: sl(),
          ),
        ),
        BlocProvider(
          create: (context) => ShoeBloc(
            getShoesUseCase: sl(),
          ),
        ),
        BlocProvider(
          create: (context) => CartBloc(
            getCartUseCase: sl(),
            addToCartUseCase: sl(),
            updateCartItemUseCase: sl(),
            removeFromCartUseCase: sl(),
          ),
        ),
        BlocProvider(
          create: (context) => OrderBloc(
            getUserOrdersUseCase: sl(),
            createOrderUseCase: sl(),
            getOrderByIdUseCase: sl(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        routerConfig: _router,
      ),
    );
  }
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/shoe-detail/:id',
      builder: (context, state) {
        final shoeId = state.pathParameters['id']!;
        return ShoeDetailScreen(shoeId: shoeId);
      },
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/orders',
      builder: (context, state) => const OrderListScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
