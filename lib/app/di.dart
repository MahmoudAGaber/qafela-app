import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

// Data Layer
import '../data/network/dio_factory.dart';
import '../data/datasource/remote_data_source.dart';
import '../data/datasource/remote_data_source_impl.dart';
import '../data/datasource/local_data_source.dart';
import '../data/datasource/local_data_source_impl.dart';
import '../data/repository/repository_impl.dart';
import '../data/services/network_info.dart';

// Domain Layer
import '../domain/repository/repository.dart';
import '../domain/usecases/get_drop_items_usecase.dart';
import '../domain/usecases/get_leaderboard_usecase.dart';
import '../domain/usecases/get_weekly_leaderboard_usecase.dart';
import '../domain/usecases/get_wallet_usecase.dart';
import '../domain/usecases/auth_usecase.dart';
import '../domain/usecases/get_user_usecase.dart';
import '../domain/usecases/get_qafala_usecase.dart';
import '../domain/usecases/buy_drop_item_usecase.dart';
import '../domain/usecases/participate_drop_usecase.dart';
import '../domain/usecases/get_drop_history_usecase.dart';
import '../domain/usecases/get_drop_purchases_usecase.dart';
import '../domain/usecases/get_inventory_usecase.dart';
import '../domain/usecases/get_barter_recipes_usecase.dart';
import '../domain/usecases/get_barter_history_usecase.dart';
import '../domain/usecases/preview_barter_usecase.dart';
import '../domain/usecases/confirm_barter_usecase.dart';
import '../domain/usecases/use_barter_usecase.dart';

// Note: AddBalanceUseCase, DeductBalanceUseCase, AddPointsUseCase, and DeductPointsUseCase
// are defined in get_wallet_usecase.dart along with GetWalletUseCase

// Presentation Layer - BLoCs
import '../presentation/home/viewModel/home_bloc.dart';
import '../presentation/wallet/viewModel/wallet_bloc.dart';
import '../presentation/leaderboard/viewModel/leaderboard_bloc.dart';
import '../presentation/profile/viewModel/profile_bloc.dart';
import '../presentation/drop/viewModel/drop_bloc.dart';
import '../presentation/barter/viewModel/barter_bloc.dart';
import '../presentation/levels/viewModel/levels_bloc.dart';
import '../presentation/achievements/viewModel/achievements_bloc.dart';
import '../presentation/settings/viewModel/theme_bloc.dart';
import '../presentation/activities/viewModel/activities_bloc.dart';
import '../presentation/drop_history/viewModel/drop_history_bloc.dart';
import '../presentation/auth/viewModel/login/login_bloc.dart';
import '../presentation/auth/viewModel/signup/signup_bloc.dart';
import '../presentation/user/viewModel/user_bloc.dart';

// App Layer
import 'app_prefs.dart';

final getIt = GetIt.instance;

Future<void> getAppModules() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());

  // App Preferences
  getIt.registerLazySingleton<AppPrefs>(() => AppPrefs());

  // Network
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));
  getIt.registerLazySingleton<DioFactory>(() => DioFactory());
  // Register Dio instance from DioFactory
  getIt.registerLazySingleton<Dio>(() => getIt<DioFactory>().dio);

  // Data Sources
  getIt.registerLazySingleton<RemoteDataSource>(() => RemoteDataSourceImpl(getIt<Dio>()));
  getIt.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl(getIt()));

  // Repository
  getIt.registerLazySingleton<Repository>(
    () => RepositoryImpl(
      getIt(), // RemoteDataSource
      getIt(), // LocalDataSource
      getIt(), // NetworkInfo
    ),
  );

  // Use Cases
  getIt.registerLazySingleton(() => GetDropItemsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetLeaderboardUseCase(getIt()));
  getIt.registerLazySingleton(() => GetWeeklyLeaderboardUseCase(getIt()));
  getIt.registerLazySingleton(() => GetUserWeeklyRankUseCase(getIt()));
  getIt.registerLazySingleton(() => GetSeasonUseCase(getIt()));
  getIt.registerLazySingleton(() => WithdrawWeeklyPointsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetWalletUseCase(getIt()));
  getIt.registerLazySingleton(() => AddBalanceUseCase(getIt()));
  getIt.registerLazySingleton(() => DeductBalanceUseCase(getIt()));
  getIt.registerLazySingleton(() => AddPointsUseCase(getIt()));
  getIt.registerLazySingleton(() => DeductPointsUseCase(getIt()));
  getIt.registerLazySingleton(() => RegisterUseCase(getIt()));
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));
  getIt.registerLazySingleton(() => GetUserUseCase(getIt()));
  getIt.registerLazySingleton(() => GetQafalaUseCase(getIt()));
  getIt.registerLazySingleton(() => BuyDropItemUseCase(getIt()));
  getIt.registerLazySingleton(() => ParticipateDropUseCase(getIt()));
  getIt.registerLazySingleton(() => GetDropHistoryUseCase(getIt()));
  getIt.registerLazySingleton(() => GetDropPurchasesUseCase(getIt()));
  getIt.registerLazySingleton(() => GetInventoryUseCase(getIt()));
  getIt.registerLazySingleton(() => GetBarterRecipesUseCase(getIt()));
  getIt.registerLazySingleton(() => GetBarterHistoryUseCase(getIt()));
  getIt.registerLazySingleton(() => PreviewBarterUseCase(getIt()));
  getIt.registerLazySingleton(() => ConfirmBarterUseCase(getIt()));
  getIt.registerLazySingleton(() => UseBarterUseCase(getIt()));

  // BLoCs
  getIt.registerFactory(() => HomeBloc(getIt(), getIt(), getIt(), getIt()));
  getIt.registerFactory(() => WalletBloc(getIt(),getIt()));
  getIt.registerFactory(() => LeaderboardBloc(getIt(), getIt(), getIt(), getIt()));
  getIt.registerFactory(() => ProfileBloc(getIt()));
  getIt.registerFactory(() => DropBloc(getIt(), getIt(), getIt(), getIt()));
  getIt.registerFactory(() => BarterBloc(getIt(), getIt(), getIt(), getIt(), getIt(), getIt()));
  getIt.registerFactory(() => LevelsBloc(getIt()));
  getIt.registerFactory(() => AchievementsBloc(getIt()));
  getIt.registerFactory(() => ThemeBloc(getIt<AppPrefs>()));
  getIt.registerFactory(() => ActivitiesBloc(getIt(), getIt(), getIt()));
  getIt.registerFactory(() => DropHistoryBloc(getIt(), getIt()));
  getIt.registerFactory(() => LoginBloc(getIt()));
  getIt.registerFactory(() => SignupBloc(getIt()));
  getIt.registerLazySingleton(() => UserBloc(getIt(), getIt(), getIt()));

  // Initialize AppPrefs
  await getIt<AppPrefs>().init();
} 
