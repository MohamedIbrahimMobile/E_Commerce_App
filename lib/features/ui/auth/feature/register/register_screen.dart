import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/ui/auth/feature/register/cubit/register_cubit.dart';
import 'package:e_commerce_app/features/ui/auth/feature/register/cubit/register_states.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_elevated_button.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/utils/flutter_toast.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController fullNameController =
  TextEditingController(text: "Mohamed Ibrahim");

  final TextEditingController phoneController =
  TextEditingController(text: "01006593764");

  final TextEditingController emailController =
  TextEditingController(text: "mohamed_ib_0100@gmail.com");

  final TextEditingController passwordController =
  TextEditingController(text: "Mohamed@1234");

  final TextEditingController rePasswordController =
  TextEditingController(text: "Mohamed@1234");

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RegisterCubit register = getIt<RegisterCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit,RegisterStates>(
        bloc: register,
        listener: (context, state) {
          if(state.registerState.isSuccess){
            ToastMessage.toastMsg('Register Success.',
                AppColors.primaryColor,
                AppColors.whiteColor
            );
            Navigator.of(context).pushReplacementNamed(
              AppRoutes.homeRoute,
            );
          }else if(state.registerState.isError){
            ToastMessage.toastMsg(state.registerState.errorMessage ??'',
                AppColors.redColor,
                AppColors.whiteColor
            );
          }
        },
      child: Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.asset(
                  AppAssets.appBarLeading,
                  height: 110.h,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 20.h),
              Text('Create Your Account', style: AppStyles.semi24White),
              SizedBox(height: 4.h),
              Text(
                'Please enter your details to get started',
                style: AppStyles.light16White,
              ),
              SizedBox(height: 24.h),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildLabel('Full Name'),
                    CustomTextFormField(
                      controller: fullNameController,
                      hintText: 'Enter your full name',
                      hintStyle: AppStyles.light18HintText,
                      validator: AppValidators.validateFullName,
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 14.h),
                    _buildLabel('Email'),
                    CustomTextFormField(
                      controller: emailController,
                      hintText: 'Enter your email',
                      hintStyle: AppStyles.light18HintText,
                      validator: AppValidators.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 14.h),
                    _buildLabel('Phone Number'),
                    CustomTextFormField(
                      controller: phoneController,
                      hintText: 'Enter your phone number',
                      hintStyle: AppStyles.light18HintText,
                      validator: AppValidators.validatePhoneNumber,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 14.h),
                    _buildLabel('Password'),
                    CustomTextFormField(
                      controller: passwordController,
                      hintText: 'Enter your password',
                      hintStyle: AppStyles.light18HintText,
                      validator: AppValidators.validatePassword,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      isPassword: true,
                    ),
                    SizedBox(height: 14.h),
                    _buildLabel('Confirm Password'),
                    CustomTextFormField(
                      controller: rePasswordController,
                      hintText: 'Confirm your password',
                      hintStyle: AppStyles.light18HintText,
                      validator: (value) =>
                          AppValidators.validateConfirmPassword(
                            value,
                            passwordController.text,
                          ),
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      isPassword: true,
                    ),
                    SizedBox(height: 24.h),
                    CustomElevatedButton(
                      backgroundColor: AppColors.whiteColor,
                      textStyle: AppStyles.semi20Primary,
                      text: 'Create Account',
                      onPressed: _submit,
                      height: 56.h,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      'Already have an account?',
                      style: AppStyles.medium18White.copyWith(fontSize: 14.sp),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.loginRoute,
                    ),
                    child: Text(
                      'Sign in',
                      style: AppStyles.semi16TextWhite.copyWith(
                        decoration: TextDecoration.underline,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ));
  }

  void _submit() {
    if (formKey.currentState?.validate() ?? false) {
      register.register(
        emailController.text,
        passwordController.text,
        fullNameController.text,
        rePasswordController.text,
        phoneController.text,
      );
    }
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        label,
        style: AppStyles.medium18White.copyWith(fontSize: 15.sp),
      ),
    );
  }
}
