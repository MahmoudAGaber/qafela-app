import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/usecases/auth_usecase.dart';
import '../../../../domain/models/model.dart';
import 'signup_event.dart';
import 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final RegisterUseCase _registerUseCase;

  SignupBloc(this._registerUseCase) : super(const SignupState.initial()) {
    on<Signup>(_onSignup);
  }

  Future<void> _onSignup(Signup event, Emitter<SignupState> emit) async {
    emit(const SignupState.loading());

    try {
      final result = await _registerUseCase.execute(event.request);
      
      result.fold(
        (failure) => emit(SignupState.error(failure.message)),
        (user) => emit(SignupState.success(user)),
      );
    } catch (e) {
      emit(SignupState.error(e.toString()));
    }
  }
}



