import 'package:e_commerce_app/core/utils/flutter_toast.dart';
import 'package:e_commerce_app/features/ui/auth/feature/login/cubit/login_cubit.dart';
import 'package:e_commerce_app/features/ui/auth/feature/login/cubit/login_states.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_routes.dart';
import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/validators.dart';
import '../../../widgets/custom_elevated_button.dart';


class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController =
      TextEditingController(text: "route_fri_c19@gmail.com");

  final TextEditingController passwordController =
      TextEditingController(text: "Route@1234");

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final LoginCubit loginCubit = getIt<LoginCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit,LoginStates>(
      bloc: loginCubit,
      listener: (context, state) {
        if(state.loginState.isSuccess){
          ToastMessage.toastMsg('Login Success.',
              AppColors.primaryColor,
              AppColors.whiteColor
          );
          Navigator.of(context).pushReplacementNamed(
            AppRoutes.homeRoute,
          );
        }else if(state.loginState.isError){
          ToastMessage.toastMsg(state.loginState.errorMessage ??'',
              AppColors.redColor,
              AppColors.whiteColor
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 50.h,
                    bottom: 50.h,
                    left: 97.w,
                    right: 97.w,
                  ),
                  child: Image.asset(
                    AppAssets.appBarLeading,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Welcome Back To The Store',
                        style: AppStyles.semi24White,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Please sign in with your mail',
                        style: AppStyles.light16White,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 20.h),
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                "User Name",
                                style: AppStyles.medium18White,
                              ),
                              CustomTextFormField(
                                isPassword: false,
                                keyboardType: TextInputType.emailAddress,
                                isObscureText: false,
                                hintText: "enter your email",
                                hintStyle: AppStyles.light18HintText,
                                filledColor: AppColors.whiteColor,
                                controller: emailController,
                                validator: AppValidators.validateEmail,
                              ),
                              Text(
                                "Password",
                                style: AppStyles.medium18White,
                              ),
                              CustomTextFormField(
                                isPassword: true,
                                keyboardType: TextInputType.visiblePassword,
                                isObscureText: true,
                                hintText: "enter your password",
                                hintStyle: AppStyles.light18HintText,
                                filledColor: AppColors.whiteColor,
                                controller: passwordController,
                                validator: AppValidators.validatePassword,
                              ),
                              InkWell(
                                onTap: () {},
                                child: Text(
                                  'Forgot Password',
                                  style: AppStyles.regular18White,
                                  textAlign: TextAlign.end,
                                ),
                              ),
                              BlocBuilder<LoginCubit,LoginStates>(
                                bloc: loginCubit,
                                builder: (context, state) {
                                  if(!state.loginState.isLoading){
                                    return Padding(
                                      padding: EdgeInsets.only(top: 35.h),
                                      child: CustomElevatedButton(
                                        backgroundColor: AppColors.whiteColor,
                                        textStyle: AppStyles.semi20Primary,
                                        text: "Login",
                                        onPressed: () {
                                          if (formKey.currentState!.validate()) {
                                            loginCubit.login(
                                              emailController.text,
                                              passwordController.text,
                                            );
                                          }
                                        },
                                      ),
                                    );
                                  }else{
                                    return Center(child: CircularProgressIndicator(
                                      backgroundColor: AppColors.whiteColor,
                                    ),
                                    );
                                  }
                                },
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 30.h),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      AppRoutes.registerRoute,
                                    );
                                  },
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Don\'t have an account? Create Account',
                                          style: AppStyles.medium18White,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
