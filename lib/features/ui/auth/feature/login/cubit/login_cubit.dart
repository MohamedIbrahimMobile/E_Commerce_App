import 'package:e_commerce_app/core/utils/resource.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/login/login_request.dart';
import 'package:e_commerce_app/features/ui/auth/domain/use_case/login_use_case.dart';
import 'package:e_commerce_app/features/ui/auth/feature/login/cubit/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginStates>{
  final LoginUseCase _loginUseCase ;
  LoginCubit({required LoginUseCase loginUseCase})
      : _loginUseCase = loginUseCase,
        super(LoginStates.initial());

  void login(String email , String password) async {
    emit(LoginStates(loginState: Resource.loading()));
    LoginRequest loginRequest = LoginRequest(
        email: email,
        password: password
    );
    var result = await _loginUseCase(loginRequest);
    if(result.isSuccess) {
      emit(LoginStates(loginState: Resource.success(data: null)));
    }else{
    emit(LoginStates(loginState: Resource.error(errorMessage: result.getError.errors)));
  }
  }
}
