import 'package:e_commerce_app/features/auth/data/model/user_model.dart';

enum ProfileStatus { initial, loading, success, failure }

class ProfileState {
  final ProfileStatus status;
  final UserModel? user;
  final String? message;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.user,
    this.message,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserModel? user,
    String? message,
    bool clearMessage = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      user: user ?? this.user,
      message: clearMessage ? null : message ?? this.message,
    );
  }
}
