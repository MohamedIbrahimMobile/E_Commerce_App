import 'package:e_commerce_app/core/utils/toast_message.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:e_commerce_app/features/auth/ui/widgets/auth_password_field.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_cubit.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_state.dart';

class ChangePasswordBottomSheet extends StatefulWidget {
  const ChangePasswordBottomSheet({super.key});

  @override
  State<ChangePasswordBottomSheet> createState() =>
      _ChangePasswordBottomSheetState();
}

class _ChangePasswordBottomSheetState extends State<ChangePasswordBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;

    final currentPassword = _currentPasswordController.text;
    final newPassword = _newPasswordController.text;

    if (currentPassword == newPassword) {
      final colors = Theme.of(context).colorScheme;

      await ToastMessage.toastMsg(
        'New password must be different from current password.',
        colors.error,
        colors.onError,
      );

      return;
    }

    final cubit = context.read<ProfileCubit>();

    await cubit.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      rePassword: _confirmPasswordController.text,
    );

    if (!mounted) return;

    final state = cubit.state;
    final colors = Theme.of(context).colorScheme;

    if (state.status == ProfileStatus.success) {
      await ToastMessage.toastMsg(
        state.message ?? 'Password changed successfully.',
        colors.primary,
        colors.onPrimary,
      );

      if (!mounted) return;
      Navigator.pop(context);
    } else {
      await ToastMessage.toastMsg(
        state.message ?? 'Something went wrong.',
        colors.error,
        colors.onError,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final isLoading = state.status == ProfileStatus.loading;

        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 12,
            bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.outlineVariant,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text('Change Password', style: textTheme.titleMedium),

                  const SizedBox(height: 6),

                  Text(
                    'Create a new password for your account.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(height: 28),

                  AuthPasswordField(
                    controller: _currentPasswordController,
                    hint: 'Enter current password',
                    obscureText: _obscureCurrentPassword,
                    onToggle: () {
                      setState(() {
                        _obscureCurrentPassword = !_obscureCurrentPassword;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your current password';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  AuthPasswordField(
                    controller: _newPasswordController,
                    hint: 'Enter new password',
                    obscureText: _obscureNewPassword,
                    onToggle: () {
                      setState(() {
                        _obscureNewPassword = !_obscureNewPassword;
                      });
                    },
                    validator: AppValidators.validatePassword,
                  ),

                  const SizedBox(height: 20),

                  AuthPasswordField(
                    controller: _confirmPasswordController,
                    hint: 'Confirm new password',
                    obscureText: _obscureConfirmPassword,
                    onToggle: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                    validator: (value) => AppValidators.validateConfirmPassword(
                      value,
                      _newPasswordController.text,
                    ),
                  ),

                  const SizedBox(height: 28),

                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _changePassword,
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Update Password'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
