import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/usecases/get_user_usecase.dart';
import '../../../../domain/models/model.dart';
import '../../../../domain/repository/repository.dart';
import '../../../../app/app_prefs.dart';
import '../../../../app/di.dart';
import '../../../../domain/usecases/BaseUsecase.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUserUseCase _getUserUseCase;
  final Repository _repository;
  final AppPrefs _appPrefs;

  UserBloc(
    this._getUserUseCase,
    this._repository,
    this._appPrefs,
  ) : super(const UserState.initial()) {
    on<GetUser>(_onGetUser);
    on<UpdateUser>(_onUpdateUser);
    on<Logout>(_onLogout);
    on<RefreshUser>(_onRefreshUser);
  }

  Future<void> _onGetUser(GetUser event, Emitter<UserState> emit) async {
    emit(const UserState.loading());

    try {
      final result = await _getUserUseCase.execute(NoParams());
      
      result.fold(
        (failure) => emit(UserState.error(failure.message)),
        (user) => emit(UserState.loaded(user)),
      );
    } catch (e) {
      emit(UserState.error(e.toString()));
    }
  }

  Future<void> _onUpdateUser(UpdateUser event, Emitter<UserState> emit) async {
    try {
      final result = await _repository.updateUser(event.user);
      
      result.fold(
        (failure) => emit(UserState.error(failure.message)),
        (user) => emit(UserState.loaded(user)),
      );
    } catch (e) {
      emit(UserState.error(e.toString()));
    }
  }

  Future<void> _onLogout(Logout event, Emitter<UserState> emit) async {
    await _appPrefs.clearUserData();
    await _appPrefs.removeToken();
    emit(const UserState.loggedOut());
  }

  Future<void> _onRefreshUser(RefreshUser event, Emitter<UserState> emit) async {
    // Don't show loading state for refresh, just update silently
    try {
      final result = await _getUserUseCase.execute(NoParams());
      
      result.fold(
        (failure) {
          // On error, keep current state if we have a user
          if (state is Loaded) {
            // Keep the current loaded state
            return;
          }
          emit(UserState.error(failure.message));
        },
        (user) => emit(UserState.loaded(user)),
      );
    } catch (e) {
      // On error, keep current state if we have a user
      if (state is Loaded) {
        return;
      }
      emit(UserState.error(e.toString()));
    }
  }
}



