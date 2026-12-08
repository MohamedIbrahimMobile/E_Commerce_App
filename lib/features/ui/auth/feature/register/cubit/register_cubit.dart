import 'package:e_commerce_app/core/utils/resource.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/register/register_request.dart';
import 'package:e_commerce_app/features/ui/auth/domain/use_case/register_use_case.dart';
import 'package:e_commerce_app/features/ui/auth/feature/register/cubit/register_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterCubit extends Cubit<RegisterStates>{
  final RegisterUseCase _registerUseCase ;

  RegisterCubit({required RegisterUseCase registerUseCase})
      : _registerUseCase = registerUseCase,
        super(RegisterStates.initial());

  void register(String email , String password , String name ,
      String rePassword , String phone) async {
    emit(RegisterStates(registerState: Resource.loading()));
    RegisterRequest registerRequest = RegisterRequest(
        name: name,
        email: email,
        phone: phone,
        password: password,
        rePassword: rePassword
    );
    var result = await _registerUseCase(registerRequest);
    if(result.isSuccess) {
      emit(RegisterStates(registerState: Resource.success(data: null)));
    }else{
    emit(RegisterStates(registerState: Resource.error(errorMessage: result.getError.errors)));
  }
  }
}
