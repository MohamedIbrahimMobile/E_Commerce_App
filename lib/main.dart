import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/theme_cubit/theme_cubit.dart';
import 'package:e_commerce_app/core/theme_cubit/theme_state.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/app_theme.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/ui/screens/auth_screen.dart';
import 'package:e_commerce_app/features/auth/ui/screens/forgot_password_screen.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_cubit.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_cubit.dart';
import 'package:e_commerce_app/features/cart/cart_screen.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/home/home_screen.dart';
import 'package:e_commerce_app/features/product_details/ui/product_detail_screen.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefsUtils.init();
  await configureDependencies();

  final themeCubit = getIt<ThemeCubit>();
  await themeCubit.loadTheme();

  final authCubit = getIt<AuthCubit>();
  await authCubit.verifyToken();

  final cartCubit = getIt<CartCubit>();

  final isLoggedIn = authCubit.state.isAuthenticated;

  await authCubit.close();

  runApp(MyApp(isLoggedIn: isLoggedIn, themeCubit: themeCubit, cartCubit: cartCubit,));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final ThemeCubit themeCubit;
  final CartCubit cartCubit;

  const MyApp({super.key, required this.isLoggedIn, required this.themeCubit, required this.cartCubit,});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: themeCubit),
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        BlocProvider(create: (_) => getIt<ProfileCubit>()),
        BlocProvider(create: (_) => getIt<BrowseCubit>()),
        BlocProvider(create: (_) => getIt<HomeCubit>()),
        BlocProvider(create: (_) => getIt<SavedCubit>()),
        BlocProvider.value(value: cartCubit),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: const Size(430, 932),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                initialRoute: isLoggedIn
                    ? AppRoutes.homeRoute
                    : AppRoutes.authRoute,
                routes: {
                  AppRoutes.authRoute: (context) => const AuthScreen(),
                  AppRoutes.forgetPasswordRoute: (context) =>
                      const ForgotPasswordScreen(),
                  AppRoutes.homeRoute: (context) => const HomeScreen(),
                  AppRoutes.cartRoute: (context) => const CartScreen(),
                  AppRoutes.productDetailsRoute: (context) {
                    final productId =
                        ModalRoute.of(context)!.settings.arguments as String;
                    return ProductDetailScreen(productId: productId);
                  },
                },
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state.themeMode,
              );
            },
          );
        },
      ),
    );
  }
}
