import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/toast_message.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_state.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/auth_card.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/brand_header.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/welcome_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  int _selectedTabIndex = 0;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  final AuthCubit auth = getIt<AuthCubit>();

  // Register Controllers
  final TextEditingController _registerNameController = TextEditingController();
  final TextEditingController _registerEmailController =
      TextEditingController();
  final TextEditingController _registerPhoneController =
      TextEditingController();
  final TextEditingController _registerPasswordController =
      TextEditingController();
  final TextEditingController _registerConfirmPasswordController =
      TextEditingController();

  // Login Controllers
  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _loginPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _registerNameController.dispose();
    _registerEmailController.dispose();
    _registerPhoneController.dispose();
    _registerPasswordController.dispose();
    _registerConfirmPasswordController.dispose();

    _loginEmailController.dispose();
    _loginPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocListener<AuthCubit, AuthState>(
      bloc: auth,
      listener: (context, state) {
        if (state.status == AuthStatus.success && state.isAuthenticated) {
          Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
        } else if (state.status == AuthStatus.failure) {
          ToastMessage.toastMsg(
            state.message ?? 'Something went wrong',
            colors.error,
            colors.onError,
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                bottom: 20.h,
                top: 30.h,
              ),
              child: Column(
                children: [
                  const BrandHeader(),

                  SizedBox(height: 30.h),

                  WelcomeSection(selectedTabIndex: _selectedTabIndex),

                  SizedBox(height: 25.h),

                  BlocBuilder<AuthCubit, AuthState>(
                    bloc: auth,
                    builder: (context, state) {
                      return AuthCard(
                        selectedTabIndex: _selectedTabIndex,
                        onTabChanged: (index) {
                          setState(() => _selectedTabIndex = index);
                        },

                        // Register
                        nameController: _registerNameController,
                        registerEmailController: _registerEmailController,
                        phoneController: _registerPhoneController,
                        registerPasswordController: _registerPasswordController,
                        confirmPasswordController:
                            _registerConfirmPasswordController,

                        // Login
                        loginEmailController: _loginEmailController,
                        loginPasswordController: _loginPasswordController,

                        obscurePassword: _obscurePassword,
                        obscureConfirmPassword: _obscureConfirmPassword,

                        onTogglePassword: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        onToggleConfirmPassword: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },

                        loginFormKey: loginFormKey,
                        registerFormKey: registerFormKey,
                        auth: auth,
                        isLoading: state.status == AuthStatus.loading,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
