import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/flutter_toast.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_state.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/auth_field.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/auth_password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/forgot_password_steps.dart';
import '../widgets/otp_input.dart';
import '../widgets/resend_code_timer.dart';

class ForgotPasswordCard extends StatefulWidget {
  const ForgotPasswordCard({super.key});

  @override
  State<ForgotPasswordCard> createState() => _ForgotPasswordCardState();
}

class _ForgotPasswordCardState extends State<ForgotPasswordCard> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _emailFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  int _currentStep = 0;
  String _resetCode = '';

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _sendResetCode() async {
    if (!_emailFormKey.currentState!.validate()) return;

    final authCubit = context.read<AuthCubit>();

    await authCubit.forgotPassword(email: _emailController.text.trim());

    if (!mounted) return;

    if (authCubit.state.status == AuthStatus.success) {
      setState(() {
        _currentStep = 1;
      });
    } else {
      await _showToast(authCubit.state.message, isError: true);
    }
  }

  Future<void> _verifyResetCode() async {
    if (_resetCode.length != 6) return;

    final authCubit = context.read<AuthCubit>();

    await authCubit.verifyResetCode(resetCode: _resetCode);

    if (!mounted) return;

    if (authCubit.state.status == AuthStatus.success) {
      setState(() {
        _currentStep = 2;
      });
    } else {
      await _showToast(authCubit.state.message, isError: true);
    }
  }

  Future<void> _resetPassword() async {
    if (!_passwordFormKey.currentState!.validate()) return;

    final authCubit = context.read<AuthCubit>();

    await authCubit.resetPassword(
      email: _emailController.text.trim(),
      newPassword: _passwordController.text,
    );

    if (!mounted) return;

    if (authCubit.state.status == AuthStatus.success) {
      await _showToast(authCubit.state.message, isError: false);

      if (!mounted) return;

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.authRoute,
        (route) => false,
      );
    } else {
      await _showToast(authCubit.state.message, isError: true);
    }
  }

  Future<bool> _resendCode() async {
    final authCubit = context.read<AuthCubit>();

    await authCubit.forgotPassword(email: _emailController.text.trim());

    if (!mounted) return false;

    final success = authCubit.state.status == AuthStatus.success;

    if (!success) {
      await _showToast(authCubit.state.message, isError: true);
    }

    return success;
  }

  Future<void> _showToast(String? message, {required bool isError}) async {
    if (message == null || message.isEmpty) return;

    final colors = Theme.of(context).colorScheme;

    await ToastMessage.toastMsg(
      message,
      isError ? colors.error : colors.primary,
      isError ? colors.onError : colors.onPrimary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.loading;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ForgotPasswordSteps(currentStep: _currentStep),

              SizedBox(height: 30.h),

              if (_currentStep == 0) ...[
                Form(
                  key: _emailFormKey,
                  child: AuthField(
                    controller: _emailController,
                    label: 'EMAIL ADDRESS',
                    hint: 'you@example.com',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: AppValidators.validateEmail,
                  ),
                ),

                SizedBox(height: 20.h),

                _buildButton(
                  text: 'Send Verification Code',
                  isLoading: isLoading,
                  onPressed: _sendResetCode,
                ),
              ],

              if (_currentStep == 1) ...[
                Text('VERIFICATION CODE', style: textTheme.labelSmall),

                SizedBox(height: 12.h),

                OtpInput(
                  key: const ValueKey('reset_otp'),
                  onChanged: (value) {
                    setState(() {
                      _resetCode = value;
                    });
                  },
                ),

                SizedBox(height: 20.h),

                ResendCodeTimer(onResend: _resendCode),

                SizedBox(height: 24.h),

                _buildButton(
                  text: 'Verify Code',
                  isLoading: isLoading,
                  onPressed: _resetCode.length == 6 ? _verifyResetCode : null,
                ),
              ],

              if (_currentStep == 2) ...[
                Form(
                  key: _passwordFormKey,
                  child: Column(
                    children: [
                      AuthPasswordField(
                        controller: _passwordController,
                        hint: 'New password',
                        obscureText: _obscurePassword,
                        onToggle: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: AppValidators.validatePassword,
                      ),

                      SizedBox(height: 16.h),

                      AuthPasswordField(
                        controller: _confirmPasswordController,
                        hint: 'Confirm new password',
                        obscureText: _obscureConfirmPassword,
                        onToggle: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        validator: (value) {
                          return AppValidators.validateConfirmPassword(
                            value,
                            _passwordController.text,
                          );
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 25.h),

                _buildButton(
                  text: 'Reset Password',
                  isLoading: isLoading,
                  onPressed: _resetPassword,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildButton({
    required String text,
    required bool isLoading,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 22.w,
                height: 22.h,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(text),
      ),
    );
  }
}
