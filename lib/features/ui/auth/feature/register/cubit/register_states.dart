import 'package:e_commerce_app/core/utils/resource.dart';

class RegisterStates<T> {
  late Resource<T> registerState ;
  RegisterStates({required this.registerState});

  RegisterStates.initial(){
    registerState = Resource.initial();
  }
}