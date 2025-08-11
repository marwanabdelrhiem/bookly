import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/core/theming/colors_app.dart';
import 'package:bookly/festures/home/data/repo/home_repo_impl.dart';
import 'package:bookly/festures/home/ui/manager/all_books_cubit/all_books_cubit.dart';
import 'package:bookly/festures/home/ui/manager/best_seller_books_cubit/best_seller_books_cubit.dart';
import 'package:bookly/festures/splash/ui/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/di/service_locator.dart';
import 'core/routing/routes.dart';
import 'festures/auth/data/ui/view/login_screen.dart';
import 'festures/auth/data/ui/view/signup_screen.dart';
import 'festures/home/ui/view/home_screen.dart';

final getIt = GetIt.instance;

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
          AllBooksCubit(getIt.get<HomeRepoImpl>())..getAllBooks(),
        ),
        BlocProvider(
          create: (context) =>
          BestSellerCubit(getIt.get<HomeRepoImpl>())..getBestSellerBooks(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          Routes.login: (context) => const LoginScreen(),
          Routes.signup: (context) => const SignupScreen(), //
          Routes.home: (context) => const HomeScreen(),
        },
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: ColorsApp.primaryColor,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}