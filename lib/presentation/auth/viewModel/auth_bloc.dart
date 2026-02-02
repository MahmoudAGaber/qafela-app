import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/auth_usecase.dart';
import '../../../domain/models/model.dart';
import '../../../app/app_prefs.dart';
import '../../../app/di.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase _registerUseCase;
  final LoginUseCase _loginUseCase;

  AuthBloc(
    this._registerUseCase,
    this._loginUseCase,
  ) : super(const AuthState.initial()) {
    on<Register>(_onRegister);
    on<Login>(_onLogin);
    on<Logout>(_onLogout);
  }

  Future<void> _onRegister(Register event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    try {
      final result = await _registerUseCase.execute(event.request);
      
      result.fold(
        (failure) => emit(AuthState.error(failure.message)),
        (user) => emit(AuthState.authenticated(user)),
      );
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onLogin(Login event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    try {
      final result = await _loginUseCase.execute(event.request);
      
      result.fold(
        (failure) => emit(AuthState.error(failure.message)),
        (user) => emit(AuthState.authenticated(user)),
      );
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onLogout(Logout event, Emitter<AuthState> emit) async {
    try {
      final appPrefs = getIt<AppPrefs>();
      // Remove tokens and user data
      await appPrefs.clearUserData();
      emit(const AuthState.unauthenticated());
    } catch (e) {
      // Even if there's an error, still emit unauthenticated state
      emit(const AuthState.unauthenticated());
    }
  }
}


