import 'package:e_commerce_app/core/utils/resource.dart';

class LoginStates<T> {
  late Resource<T> loginState ;
  LoginStates({required this.loginState});

  LoginStates.initial(){
    loginState = Resource.initial();
  }
}