import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/auth_field.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/auth_password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthCard extends StatelessWidget {
  const AuthCard({
    super.key,
    required this.selectedTabIndex,
    required this.onTabChanged,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.registerFormKey,
    required this.loginFormKey,
    required this.auth,
    required this.isLoading,
  });

  final int selectedTabIndex;
  final ValueChanged<int> onTabChanged;

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  final bool obscurePassword;
  final bool obscureConfirmPassword;

  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;

  final GlobalKey<FormState> loginFormKey;
  final GlobalKey<FormState> registerFormKey;

  final AuthCubit auth;
  final bool isLoading;

  bool get isRegister => selectedTabIndex == 1;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Theme.of(context).cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Form(
          key: isRegister ? registerFormKey : loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthTabSwitcher(
                selectedIndex: selectedTabIndex,
                onChanged: onTabChanged,
              ),

              SizedBox(height: 20.h),

              if (isRegister) ...[
                AuthField(
                  label: 'FULL NAME',
                  controller: nameController,
                  hint: 'Enter your full name',
                  icon: Icons.person_outline_rounded,
                  validator: AppValidators.validateFullName,
                ),
                SizedBox(height: 16.h),
              ],

              AuthField(
                label: 'EMAIL ADDRESS',
                controller: emailController,
                hint: 'Enter your email',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: AppValidators.validateEmail,
              ),

              if (isRegister) ...[
                SizedBox(height: 16.h),
                AuthField(
                  label: 'MOBILE NUMBER',
                  controller: phoneController,
                  hint: '+20 100 234 5678',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: AppValidators.validatePhoneNumber,
                ),
              ],

              SizedBox(height: 16.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('PASSWORD', style: textTheme.labelSmall),
                  if (!isRegister)
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.forgetPasswordRoute,
                      ),
                      child: Text(
                        'Forgot password?',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                ],
              ),

              SizedBox(height: 10.h),

              AuthPasswordField(
                controller: passwordController,
                hint: 'Enter your password',
                obscureText: obscurePassword,
                onToggle: onTogglePassword,
                validator: (val) => AppValidators.validatePassword(val),
              ),

              if (isRegister) ...[
                SizedBox(height: 16.h),
                Text('CONFIRM PASSWORD', style: textTheme.labelSmall),
                SizedBox(height: 10.h),
                AuthPasswordField(
                  controller: confirmPasswordController,
                  hint: 'Confirm your password',
                  obscureText: obscureConfirmPassword,
                  onToggle: onToggleConfirmPassword,
                  validator: (val) => AppValidators.validateConfirmPassword(
                    val,
                    passwordController.text,
                  ),
                ),
              ],

              SizedBox(height: 20.h),

              SizedBox(
                height: 55.h,
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : isRegister
                      ? _register
                      : _login,
                  child: isLoading
                      ? SizedBox(
                          width: 20.w,
                          height: 20.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: colorScheme.primary,
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(isRegister ? 'Create Account' : 'Sign In'),
                            SizedBox(width: 8.w),
                            Icon(Icons.arrow_forward_rounded, size: 18.sp),
                          ],
                        ),
                ),
              ),

              SizedBox(height: 20.h),

              Row(
                children: [
                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.h),
                    child: Text('OR', style: textTheme.labelSmall),
                  ),
                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                ],
              ),

              SizedBox(height: 20.h),

              SizedBox(
                height: 52.h,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: colorScheme.surfaceContainerLow,
                    foregroundColor: colorScheme.onSurface,
                    side: BorderSide(color: colorScheme.outlineVariant),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppAssets.googleLogo),
                      SizedBox(width: 15.w),
                      Text('Continue with Google', style: textTheme.titleSmall),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _register() {
    if (registerFormKey.currentState?.validate() ?? false) {
      auth.signUp(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        rePassword: confirmPasswordController.text,
        phone: phoneController.text.trim(),
      );
    }
  }

  void _login() {
    if (loginFormKey.currentState?.validate() ?? false) {
      auth.signIn(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    }
  }
}

class AuthTabSwitcher extends StatelessWidget {
  const AuthTabSwitcher({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: TabButton(
              label: 'Sign In',
              isActive: selectedIndex == 0,
              onTap: () => onChanged(0),
            ),
          ),
          Expanded(
            child: TabButton(
              label: 'Create Account',
              isActive: selectedIndex == 1,
              onTap: () => onChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  const TabButton({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isActive
              ? colorScheme.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: textTheme.titleSmall?.copyWith(
            color: isActive
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
