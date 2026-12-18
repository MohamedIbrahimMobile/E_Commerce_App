import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/flutter_toast.dart';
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

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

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
            colors.primary,
            colors.onPrimary,
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  const BrandHeader(),

                  const SizedBox(height: 24),

                  WelcomeSection(selectedTabIndex: _selectedTabIndex),

                  const SizedBox(height: 24),

                  BlocBuilder<AuthCubit, AuthState>(
                    bloc: auth,
                    builder: (context, state) {
                      return AuthCard(
                        selectedTabIndex: _selectedTabIndex,
                        onTabChanged: (index) {
                          setState(() => _selectedTabIndex = index);
                        },
                        nameController: _nameController,
                        emailController: _emailController,
                        phoneController: _phoneController,
                        passwordController: _passwordController,
                        confirmPasswordController: _confirmPasswordController,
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
