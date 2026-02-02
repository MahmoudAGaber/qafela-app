import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../home/views/home_screen_view.dart';
import '../../drop/views/drop_view.dart';
import '../../drop/viewModel/drop_bloc.dart';
import '../../drop/viewModel/drop_event.dart';
import '../../leaderboard/views/leaderboard_view.dart';
import '../../leaderboard/viewModel/leaderboard_bloc.dart';
import '../../profile/views/profile_view.dart';
import '../../profile/viewModel/profile_bloc.dart';
import '../../profile/viewModel/profile_event.dart';
import '../../../app/di.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../../common/widgets/daily_login_widget.dart';

enum MainTab { home, drop, leaderboard, profile }

class MainNavigationView extends StatefulWidget {
  const MainNavigationView({super.key});

  @override
  State<MainNavigationView> createState() => _MainNavigationViewState();
}

class _MainNavigationViewState extends State<MainNavigationView> {
  MainTab _currentTab = MainTab.home;
  final Map<MainTab, GlobalKey<NavigatorState>> _navigatorKeys = {
    MainTab.home: GlobalKey<NavigatorState>(),
    MainTab.drop: GlobalKey<NavigatorState>(),
    MainTab.leaderboard: GlobalKey<NavigatorState>(),
    MainTab.profile: GlobalKey<NavigatorState>(),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final currentNavigator = _navigatorKeys[_currentTab];
          if (currentNavigator?.currentState?.canPop() ?? false) {
            currentNavigator?.currentState?.pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Stack(
          children: [
            _buildTabView(MainTab.home),
            _buildTabView(MainTab.drop),
            _buildTabView(MainTab.leaderboard),
            _buildTabView(MainTab.profile),
            // Daily login widget (invisible, handles daily login logic)
            const DailyLoginWidget(),
          ],
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentTab: _currentTab,
          onTabChanged: (tab) {
            setState(() {
              _currentTab = tab;
            });
          },
        ),
      ),
    );
  }

  Widget _buildTabView(MainTab tab) {
    final isCurrentTab = _currentTab == tab;
    
    return IgnorePointer(
      ignoring: !isCurrentTab,
      child: Opacity(
        opacity: isCurrentTab ? 1.0 : 0.0,
        child: Navigator(
          key: _navigatorKeys[tab],
          onGenerateRoute: (settings) {
            return MaterialPageRoute(
              builder: (_) => _buildScreenForTab(tab),
              settings: settings,
            );
          },
        ),
      ),
    );
  }

  Widget _buildScreenForTab(MainTab tab) {
    switch (tab) {
      case MainTab.home:
        return const HomeScreenView();
      
      case MainTab.drop:
        return BlocProvider(
          create: (context) => getIt<DropBloc>()..add(const DropEvent.loadDropSession()),
          child: const DropView(),
        );
      
      case MainTab.leaderboard:
        return BlocProvider(
          create: (context) => getIt<LeaderboardBloc>(),
          child: const LeaderboardView(),
        );
      
      case MainTab.profile:
        return BlocProvider(
          create: (context) => getIt<ProfileBloc>()..add(const ProfileEvent.loadProfile()),
          child: const ProfileView(),
        );
    }
  }
}

