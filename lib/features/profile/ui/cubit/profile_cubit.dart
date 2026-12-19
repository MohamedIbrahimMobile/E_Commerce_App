import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_profile_use_case.dart';
import '../../domain/use_cases/update_profile_use_case.dart';
import '../../domain/use_cases/change_password_use_case.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final ChangePasswordUseCase changePasswordUseCase;

  ProfileCubit({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
    required this.changePasswordUseCase,
  }) : super(const ProfileState());

  // Get profile
  Future<void> getProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearMessage: true));

    try {
      final user = await getProfileUseCase();

      print('Wishlist Count: ${user.wishlistCount}');

      emit(state.copyWith(status: ProfileStatus.success, user: user));
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }

  // Update name and phone
  Future<void> updateProfile({
    required String name,
    required String phone,
  }) async {
    emit(state.copyWith(status: ProfileStatus.loading, clearMessage: true));

    try {
      final message = await updateProfileUseCase(name: name, phone: phone);

      // Refresh profile to get the updated user data.
      final user = await getProfileUseCase();

      emit(
        state.copyWith(
          status: ProfileStatus.success,
          user: user,
          message: message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }

  // Change password
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String rePassword,
  }) async {
    emit(state.copyWith(status: ProfileStatus.loading, clearMessage: true));

    try {
      await changePasswordUseCase(
        currentPassword: currentPassword,
        newPassword: newPassword,
        rePassword: rePassword,
      );

      emit(
        state.copyWith(
          status: ProfileStatus.success,
          message: 'Password changed successfully.',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }
}
