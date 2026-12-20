import 'package:e_commerce_app/core/network/api_exception.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/forgot_password_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/reset_password_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_in_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_out_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/sign_up_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/verify_reset_code_use_case.dart';
import 'package:e_commerce_app/features/auth/domain/use_case/verify_token_use_case.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final SignUpUseCase signUpUseCase;
  final SignInUseCase signInUseCase;
  final ForgotPasswordUseCase forgotPasswordUseCase;
  final VerifyResetCodeUseCase verifyResetCodeUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final VerifyTokenUseCase verifyTokenUseCase;
  final SignOutUseCase signOutUseCase;
  final CartCubit cartCubit;

  AuthCubit({
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.forgotPasswordUseCase,
    required this.verifyResetCodeUseCase,
    required this.resetPasswordUseCase,
    required this.verifyTokenUseCase,
    required this.signOutUseCase,
    required this.cartCubit,
  }) : super(const AuthState());

  String _getErrorMessage(Object error) {
    if (error is ApiException) {
      return error.message;
    }
    return 'Something went wrong. Please try again.';
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      final user = await signUpUseCase(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone,
      );

      await cartCubit.getCart();

      emit(
        state.copyWith(
          status: AuthStatus.success,
          user: user,
          isAuthenticated: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      final user = await signInUseCase(email: email, password: password);

      await cartCubit.getCart();

      emit(
        state.copyWith(
          status: AuthStatus.success,
          user: user,
          isAuthenticated: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> forgotPassword({required String email}) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      final message = await forgotPasswordUseCase(email: email);

      emit(state.copyWith(status: AuthStatus.success, message: message));
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> verifyResetCode({required String resetCode}) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      await verifyResetCodeUseCase(resetCode: resetCode);

      emit(
        state.copyWith(
          status: AuthStatus.success,
          message: 'Reset code verified successfully.',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      await resetPasswordUseCase(email: email, newPassword: newPassword);

      cartCubit.resetCart();

      emit(
        state.copyWith(
          status: AuthStatus.success,
          message: 'Password reset successfully.',
          isAuthenticated: false,
          clearUser: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> verifyToken() async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      final isValid = await verifyTokenUseCase();

      if (isValid) {
        await cartCubit.getCart();
      } else {
        cartCubit.resetCart();
      }

      emit(
        state.copyWith(
          status: AuthStatus.success,
          isAuthenticated: isValid,
          clearUser: true,
        ),
      );
    } catch (error) {
      cartCubit.resetCart();

      emit(
        state.copyWith(
          status: AuthStatus.failure,
          isAuthenticated: false,
          clearUser: true,
          message: _getErrorMessage(error),
        ),
      );
    }
  }

  Future<void> signOut() async {
    emit(state.copyWith(status: AuthStatus.loading, clearMessage: true));

    try {
      await signOutUseCase();

      cartCubit.resetCart();

      emit(
        state.copyWith(
          status: AuthStatus.success,
          isAuthenticated: false,
          clearUser: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: _getErrorMessage(error),
        ),
      );
    }
  }
}
