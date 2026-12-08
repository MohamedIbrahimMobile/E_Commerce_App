import 'package:e_commerce_app/core/cache/shared_prefs/shared_prefs_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/di.dart';
import 'core/utils/app_routes.dart';
import 'core/utils/app_theme.dart';
import 'core/utils/my_bloc_observer.dart';
import 'features/ui/auth/feature/login/login_screen.dart';
import 'features/ui/auth/feature/register/register_screen.dart';
import 'features/ui/commerce/home_screen/home_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsUtils.init();
  configureDependencies();
  //todo: get token
  SharedPrefsUtils prefsUtils = getIt();
  String? token = prefsUtils.getData(key: 'token') as String?;
  Bloc.observer = MyBlocObserver();
  runApp(MyApp(
    isLoggedIn: token?.isNotEmpty ?? false,
  ));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, this.isLoggedIn = false});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: isLoggedIn ? AppRoutes.homeRoute : AppRoutes.loginRoute,
          routes: {
            AppRoutes.loginRoute: (context) => LoginScreen(),
            AppRoutes.registerRoute: (context) => RegisterScreen(),
            AppRoutes.homeRoute: (context) => HomeScreen(),
            //AppRoutes.cartRoute: (context) => CartScreen(),
            //AppRoutes.productRoute: (context) => ProductDetailsScreen(),
          },
          theme: AppTheme.lightTheme,
        );
      },
    );
  }
}
