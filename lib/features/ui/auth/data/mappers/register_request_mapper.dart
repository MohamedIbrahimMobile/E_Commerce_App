import 'package:e_commerce_app/features/ui/auth/data/model/request/auth/register/register_request_dto.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/register/register_request.dart';

extension RegisterRequestMapper on RegisterRequest{
  RegisterRequestDto toRegisterRequestDto(){
    return RegisterRequestDto(
      email: email,
      password: password,
      name: name,
      phone: phone,
      rePassword: rePassword
    );
  }
}