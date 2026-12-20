import 'package:e_commerce_app/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final String token;

  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.role,
    super.wishlistCount,
    required this.token,
  });

  factory UserModel.fromAuthResponse(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;

    return UserModel(
      id: user['_id']?.toString() ?? '',
      name: user['name']?.toString() ?? '',
      email: user['email']?.toString() ?? '',
      phone: user['phone']?.toString() ?? '',
      role: user['role']?.toString() ?? '',
      token: json['token']?.toString() ?? '',
    );
  }

  factory UserModel.fromProfileResponse(Map<String, dynamic> json) {
    final user = json['data'] as Map<String, dynamic>;
    final wishlist = user['wishlist'] as List? ?? [];

    return UserModel(
      id: user['_id']?.toString() ?? '',
      name: user['name']?.toString() ?? '',
      email: user['email']?.toString() ?? '',
      phone: user['phone']?.toString() ?? '',
      role: user['role']?.toString() ?? '',
      wishlistCount: wishlist.length,
      token: '',
    );
  }
}
