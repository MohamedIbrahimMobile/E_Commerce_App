import 'package:e_commerce_app/core/utils/toast_message.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:e_commerce_app/features/auth/ui/widgets/auth_field.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_cubit.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_state.dart';

class EditProfileBottomSheet extends StatefulWidget {
  const EditProfileBottomSheet({super.key});

  @override
  State<EditProfileBottomSheet> createState() => _EditProfileBottomSheetState();
}

class _EditProfileBottomSheetState extends State<EditProfileBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  late String _initialName;
  late String _initialPhone;

  @override
  void initState() {
    super.initState();

    final user = context.read<ProfileCubit>().state.user!;

    _initialName = user.name;
    _initialPhone = user.phone;

    _nameController = TextEditingController(text: _initialName);
    _phoneController = TextEditingController(text: _initialPhone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();

    // Check if anything actually changed.
    if (name == _initialName && phone == _initialPhone) {
      ToastMessage.toastMsg(
        'No changes to save.',
        Theme.of(context).colorScheme.primary,
        Theme.of(context).colorScheme.onPrimary,
      );

      Navigator.pop(context);
      return;
    }

    await context.read<ProfileCubit>().updateProfile(name: name, phone: phone);

    if (!mounted) return;

    final state = context.read<ProfileCubit>().state;
    final colors = Theme.of(context).colorScheme;

    if (state.status == ProfileStatus.success) {
      ToastMessage.toastMsg(
        state.message ?? 'Profile updated successfully.',
        colors.primary,
        colors.onPrimary,
      );

      Navigator.pop(context);
    } else if (state.status == ProfileStatus.failure) {
      ToastMessage.toastMsg(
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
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

                  Text('Edit Profile', style: textTheme.titleMedium),

                  const SizedBox(height: 6),

                  Text(
                    'Update your personal information.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(height: 28),

                  AuthField(
                    label: 'Full Name',
                    controller: _nameController,
                    hint: 'Enter your full name',
                    icon: Icons.person_outline,
                    validator: AppValidators.validateFullName,
                  ),

                  const SizedBox(height: 20),

                  AuthField(
                    label: 'Phone Number',
                    controller: _phoneController,
                    hint: 'Enter your phone number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: AppValidators.validatePhoneNumber,
                  ),

                  const SizedBox(height: 28),

                  SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _saveChanges,
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Save Changes'),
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
