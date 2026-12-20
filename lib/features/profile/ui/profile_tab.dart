import 'package:e_commerce_app/core/theme/cubit/theme_cubit.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/core/widgets/error_view.dart';
import 'package:e_commerce_app/features/auth/ui/cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_cubit.dart';
import 'package:e_commerce_app/features/profile/ui/cubit/profile_state.dart';
import 'package:e_commerce_app/features/profile/ui/widgets/change_password_bottom_sheet.dart';
import 'package:e_commerce_app/features/profile/ui/widgets/edit_profile_bottom_sheet.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  TextTheme get _textTheme => Theme.of(context).textTheme;
  ColorScheme get _colors => Theme.of(context).colorScheme;
  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  void _showSignOutDialog() {
    DialogUtils.showMessage(
      context: context,
      title: 'Sign Out',
      message: 'Are you sure you want to sign out of your account?',
      posActionName: 'Sign Out',
      posAction: _signOut,
      negActionName: 'Cancel',
      isDestructive: true,
    );
  }

  Future<void> _signOut() async {
    await context.read<AuthCubit>().signOut();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.authRoute,
      (route) => false,
    );
  }

  Future<void> _refresh() async {
    await Future.wait([
      context.read<ProfileCubit>().getProfile(),
      context.read<SavedCubit>().getWishlist(),
    ]);
  }

  @override
  void initState() {
    super.initState();

    context.read<ProfileCubit>().getProfile();

    final savedCubit = context.read<SavedCubit>();

    if (savedCubit.state is SavedInitialState) {
      savedCubit.getWishlist();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state.status == ProfileStatus.initial ||
                      state.status == ProfileStatus.loading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(30),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (state.status == ProfileStatus.failure &&
                      state.user == null) {
                    return ErrorView(
                      message:
                          state.message ??
                          'Something went wrong. Please try again.',
                      onRetry: () {
                        context.read<ProfileCubit>().getProfile();
                      },
                    );
                  }

                  final user = state.user;

                  final name = user?.name ?? 'Loading...';
                  final email = user?.email ?? '';

                  final initials = name == 'Loading...'
                      ? ''
                      : name
                            .trim()
                            .split(' ')
                            .where((part) => part.isNotEmpty)
                            .take(2)
                            .map((part) => part[0].toUpperCase())
                            .join();

                  return Card(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18.w,
                        vertical: 22.h,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 35.r,
                            backgroundColor: _colors.primary,
                            child: Text(
                              initials,
                              style: _textTheme.titleMedium?.copyWith(
                                color: _colors.onPrimary,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          SizedBox(width: 14.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: _textTheme.titleMedium,
                                ),
                                SizedBox(height: 5.h),
                                Text(
                                  email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: _textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10.w),
                          ElevatedButton(
                            onPressed: user == null
                                ? null
                                : () {
                                    showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      useSafeArea: true,
                                      backgroundColor: Theme.of(
                                        context,
                                      ).colorScheme.surface,
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(24),
                                        ),
                                      ),
                                      builder: (_) =>
                                          const EditProfileBottomSheet(),
                                    );
                                  },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(45.sp, 45.sp),
                              backgroundColor: _colors.surfaceContainer,
                              padding: EdgeInsets.zero,
                              side: BorderSide(
                                width: 1,
                                color: _colors.outlineVariant,
                              ),
                            ),
                            child: Icon(
                              Icons.edit_outlined,
                              color: _colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 20.h),

              // Statistics
              Row(
                children: [
                  _statCard('0', 'Orders'),
                  SizedBox(width: 10.w),
                  BlocBuilder<SavedCubit, SavedState>(
                    builder: (context, state) {
                      final count = context
                          .read<SavedCubit>()
                          .savedItems
                          .length;

                      return _statCard(count.toString(), 'Saved');
                    },
                  ),
                  SizedBox(width: 10.w),
                  _statCard('0', 'Addresses'),
                ],
              ),

              SizedBox(height: 24.h),

              Text('My Account', style: _textTheme.labelSmall),
              SizedBox(height: 10.h),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.lock_outline),
                      title: Text(
                        'Change Password',
                        style: _textTheme.labelLarge,
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 12.sp),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          useSafeArea: true,
                          backgroundColor: _colors.surface,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (_) => const ChangePasswordBottomSheet(),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.location_on_outlined),
                      title: Text(
                        'Saved Addresses',
                        style: _textTheme.labelLarge,
                      ),
                      subtitle: Text(
                        'New Cairo, 5th Settlement',
                        style: _textTheme.bodySmall,
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 12.sp),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.credit_card_outlined),
                      title: Text(
                        'Payment Methods',
                        style: _textTheme.labelLarge,
                      ),
                      subtitle: Text(
                        'Visa •••• 4821',
                        style: _textTheme.bodySmall,
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 12.sp),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              Text('Appearance', style: _textTheme.labelSmall),
              SizedBox(height: 10.h),

              Card(
                child: SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: Text('Dark Mode', style: _textTheme.labelLarge),
                  value: _isDark,
                  hoverColor: AppColors.transparent,
                  onChanged: (_) {
                    context.read<ThemeCubit>().toggleTheme();
                  },
                  activeTrackColor: _colors.primary,
                  activeThumbColor: _colors.onPrimary,
                  inactiveTrackColor: _colors.outlineVariant,
                  inactiveThumbColor: _colors.surfaceContainer,
                  trackOutlineColor: WidgetStatePropertyAll(_colors.surface),
                ),
              ),

              SizedBox(height: 30.h),

              ElevatedButton(
                onPressed: _showSignOutDialog,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  backgroundColor: _colors.errorContainer,
                  side: BorderSide(
                    width: 1,
                    color: _colors.error.withAlpha(60),
                  ),
                ),
                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, color: _colors.error),
                    Text(
                      'Sign Out',
                      style: _textTheme.labelSmall?.copyWith(
                        color: _colors.error,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 4.w),
          child: Column(
            children: [
              Text(value, style: _textTheme.headlineSmall),
              SizedBox(height: 4.h),
              Text(
                label,
                textAlign: TextAlign.center,
                style: _textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
