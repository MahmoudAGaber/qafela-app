import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Clean Architecture BLoCs
import '../presentation/home/viewModel/home_bloc.dart';
import '../presentation/wallet/viewModel/wallet_bloc.dart';
import '../presentation/leaderboard/viewModel/leaderboard_bloc.dart';
import '../presentation/profile/viewModel/profile_bloc.dart';
import '../presentation/drop/viewModel/drop_bloc.dart';
import '../presentation/settings/viewModel/theme_bloc.dart';
import '../presentation/activities/viewModel/activities_bloc.dart';
import '../presentation/drop_history/viewModel/drop_history_bloc.dart';
import '../presentation/user/viewModel/user_bloc.dart';

// DI
import 'di.dart';

class AppBlocProviders extends StatelessWidget {
  final Widget child;

  const AppBlocProviders({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Theme BLoC (must be first to provide theme context)
        // The theme is automatically loaded in ThemeBloc constructor
        BlocProvider(create: (context) => getIt<ThemeBloc>()),
        // User BLoC (global user state - must be available app-wide)
        BlocProvider(create: (context) => getIt<UserBloc>()),
        // Clean Architecture BLoCs
        BlocProvider(create: (context) => getIt<HomeBloc>()),
        BlocProvider(create: (context) => getIt<WalletBloc>()),
        BlocProvider(create: (context) => getIt<LeaderboardBloc>()),
        BlocProvider(create: (context) => getIt<ProfileBloc>()),
        BlocProvider(create: (context) => getIt<DropBloc>()),
        BlocProvider(create: (context) => getIt<ActivitiesBloc>()),
        BlocProvider(create: (context) => getIt<DropHistoryBloc>()),
      ],
      child: child,
    );
  }
} 