import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/usecases/auth_usecase.dart';
import '../../../../domain/models/model.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase _loginUseCase;

  LoginBloc(this._loginUseCase) : super(const LoginState.initial()) {
    on<Login>(_onLogin);
  }

  Future<void> _onLogin(Login event, Emitter<LoginState> emit) async {
    emit(const LoginState.loading());

    try {
      final result = await _loginUseCase.execute(event.request);
      
      result.fold(
        (failure) => emit(LoginState.error(failure.message)),
        (user) => emit(LoginState.success(user)),
      );
    } catch (e) {
      emit(LoginState.error(e.toString()));
    }
  }
}



