import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/models/model.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final Repository _repository;

  ProfileBloc(this._repository) : super(const ProfileState.initial()) {
    on<LoadProfile>(_onLoadProfile);
    on<RefreshProfile>(_onRefreshProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<UploadAvatar>(_onUploadAvatar);
  }

  Future<void> _onLoadProfile(LoadProfile event, Emitter<ProfileState> emit) async {
    emit(const ProfileState.loading());

    try {
      final results = await Future.wait([
        _repository.getUser(),
        _repository.getGameStats(),
        _repository.getWallet(),
      ]);

      final userResult = results[0] as Either<Failture, UserM>;
      final gameStatsResult = results[1] as Either<Failture, GameStatsM>;
      final walletResult = results[2] as Either<Failture, WalletM>;

      userResult.fold(
        (failure) => emit(ProfileState.error(failure.message)),
        (user) {
          final gameStats = gameStatsResult.fold((_) => null, (stats) => stats);
          final wallet = walletResult.fold((_) => null, (w) => w);
          emit(ProfileState.loaded(
            user: user,
            gameStats: gameStats,
            wallet: wallet,
          ));
        },
      );
    } catch (e) {
      emit(ProfileState.error(e.toString()));
    }
  }

  Future<void> _onRefreshProfile(RefreshProfile event, Emitter<ProfileState> emit) async {
    add(const ProfileEvent.loadProfile());
  }

  Future<void> _onUpdateProfile(UpdateProfile event, Emitter<ProfileState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(isUpdating: true));

      // Create updated user with new data
      // If event.avatar is a file path (starts with /), keep it in avatar field for file upload
      // If event.avatar is a URL or null, handle accordingly
      final isFilePath = event.avatar != null && 
          (event.avatar!.startsWith('/') || !event.avatar!.startsWith('http'));
      
      final updatedUser = currentState.user.copyWith(
        username: event.username,
        fullName: event.fullName,
        email: event.email,
        phone: event.phone,
        avatar: event.avatar, // File path if new file selected, or URL/null if no new file
        avatarUrl: isFilePath 
            ? currentState.user.avatarUrl // Keep existing URL when file path is provided (file will be uploaded)
            : (event.avatar ?? currentState.user.avatarUrl ?? currentState.user.avatar), // Use URL or existing
      );

      final result = await _repository.updateUser(updatedUser);
      result.fold(
        (failure) {
          emit(ProfileState.error(failure.message));
        },
        (user) {
          emit(ProfileState.loaded(user: user, isUpdating: false));
        },
      );
    }
  }

  Future<void> _onUploadAvatar(UploadAvatar event, Emitter<ProfileState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(isUpdating: true));

      // Update user with new avatar file path
      final updatedUser = currentState.user.copyWith(
        avatar: event.imagePath,
        avatarUrl: event.imagePath,
      );
      
      final result = await _repository.updateUser(updatedUser);
      result.fold(
        (failure) => emit(ProfileState.error(failure.message)),
        (user) => emit(ProfileState.loaded(user: user, isUpdating: false)),
      );
    }
  }
}
