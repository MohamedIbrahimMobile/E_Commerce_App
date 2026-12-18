import 'package:e_commerce_app/features/auth/ui/widgets/brand_header.dart';
import 'package:e_commerce_app/features/auth/ui/widgets/forgot_password_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/di.dart';
import '../cubit/auth_cubit.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: colors.surface,
          titleSpacing: 0,
          leadingWidth: 70.w,
          leading: Padding(
            padding: EdgeInsets.only(left: 20.w, top: 8.h, bottom: 5.h),
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.surfaceContainerLow,
                padding: EdgeInsets.only(left: 8.w),
                side: BorderSide(width: 1, color: colors.outlineVariant),
              ),
              child: Icon(Icons.arrow_back_ios, color: colors.onSurface),
            ),
          ),
          flexibleSpace: const SafeArea(child: Center(child: BrandHeader())),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              children: [
                SizedBox(height: 15.h),

                Text('Forgot Password', style: textTheme.headlineLarge),

                SizedBox(height: 10.h),

                Text(
                  'Enter your email address to reset your password.',
                  style: textTheme.bodySmall,
                ),

                SizedBox(height: 30.h),

                const ForgotPasswordCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
