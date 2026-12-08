import 'package:e_commerce_app/features/ui/auth/domain/entities/request/login/login_request.dart';
import '../model/request/auth/login/login_request_dto.dart';

extension LoginRequestMapper on LoginRequest{
  LoginRequestDto toLoginRequestDto(){
    return LoginRequestDto(
        email: email,
        password: password
    );
  }
}