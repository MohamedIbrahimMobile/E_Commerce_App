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
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: isRegister ? registerFormKey : loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthTabSwitcher(
                selectedIndex: selectedTabIndex,
                onChanged: onTabChanged,
              ),

              const SizedBox(height: 20),

              if (isRegister) ...[
                AuthField(
                  label: 'FULL NAME',
                  controller: nameController,
                  hint: 'Enter your full name',
                  icon: Icons.person_outline_rounded,
                  validator: AppValidators.validateFullName,
                ),
                const SizedBox(height: 16),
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
                const SizedBox(height: 16),
                AuthField(
                  label: 'MOBILE NUMBER',
                  controller: phoneController,
                  hint: '+20 100 234 5678',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: AppValidators.validatePhoneNumber,
                ),
              ],

              const SizedBox(height: 16),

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

              const SizedBox(height: 8),

              AuthPasswordField(
                controller: passwordController,
                hint: 'Enter your password',
                obscureText: obscurePassword,
                onToggle: onTogglePassword,
                validator: (val) => AppValidators.validatePassword(val),
              ),

              if (isRegister) ...[
                const SizedBox(height: 16),
                Text('CONFIRM PASSWORD', style: textTheme.labelSmall),
                const SizedBox(height: 8),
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

              const SizedBox(height: 20),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : isRegister
                      ? _register
                      : _login,
                  child: isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: colorScheme.primary,
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(isRegister ? 'Create Account' : 'Sign In'),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('OR', style: textTheme.labelSmall),
                  ),
                  Expanded(child: Divider(color: colorScheme.outlineVariant)),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: colorScheme.surfaceContainerLow,
                    foregroundColor: colorScheme.onSurface,
                    side: BorderSide(color: colorScheme.outlineVariant),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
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
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive
              ? colorScheme.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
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
