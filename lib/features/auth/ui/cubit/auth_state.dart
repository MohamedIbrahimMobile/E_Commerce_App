import '../../domain/entities/user_entity.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthState {
  final AuthStatus status;
  final UserEntity? user;
  final String? message;
  final bool isAuthenticated;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.message,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserEntity? user,
    String? message,
    bool? isAuthenticated,
    bool clearUser = false,
    bool clearMessage = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : user ?? this.user,
      message: clearMessage ? null : message ?? this.message,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}
