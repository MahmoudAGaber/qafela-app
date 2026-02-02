import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

// Existing screens
import '../achievements/viewModel/achievements_event.dart';
import '../auth/views/splash_view.dart';
import '../auth/views/login_choice_view.dart';
import '../auth/views/login_view.dart';
import '../auth/views/register_view.dart';
import '../auth/views/forgot_password_view.dart';
import '../barter/viewModel/barter_event.dart';
import '../drop/viewModel/drop_event.dart';
import '../drop/views/drop_screen_view.dart';
import '../leaderboard/views/leaderboard_screen_view.dart';
import '../levels/viewModel/levels_event.dart';
import '../profile/viewModel/profile_event.dart';
import '../wallet/viewModel/wallet_event.dart';
import '../wallet/views/wallet_view.dart';
import '../wallet/viewModel/wallet_bloc.dart';
import '../settings/views/settings_view.dart';
import '../settings/views/change_password_view.dart';
import '../barter/views/barter_view.dart';
import '../barter/views/barter_recipes_view.dart';
import '../barter/views/barter_transactions_view.dart';
import '../barter/viewModel/barter_bloc.dart';
import '../rewards/views/rewards_view.dart';
import '../wallet/widgets/wallet_service.dart';

// Home screen
import '../home/views/home_screen_view.dart';
import '../leaderboard/views/leaderboard_view.dart';
import '../leaderboard/viewModel/leaderboard_bloc.dart';
import '../profile/views/profile_view.dart';
import '../profile/viewModel/profile_bloc.dart';
import '../drop/views/drop_view.dart';
import '../drop/viewModel/drop_bloc.dart';
import '../settings/views/settings_detail_view.dart';
import '../profile/views/edit_profile_view.dart';
import '../levels/views/levels_view.dart';
import '../levels/viewModel/levels_bloc.dart';
import '../achievements/views/achievements_view.dart';
import '../achievements/viewModel/achievements_bloc.dart';
import '../activities/views/activities_view.dart';
import '../activities/viewModel/activities_bloc.dart';
import '../activities/viewModel/activities_event.dart';
import '../drop_history/views/drop_history_view.dart';
import '../drop_history/viewModel/drop_history_bloc.dart';
import '../drop_history/viewModel/drop_history_event.dart';
import '../home_main/views/main_navigation_view.dart';

// DI
import '../../app/di.dart';
import '../auth/viewModel/login/login_bloc.dart';
import '../auth/viewModel/signup/signup_bloc.dart';

class Routes {
  // Core Routes
  static const String splash = '/';
  static const String loginChoice = '/login-choice';
  
  // Traditional Routes
  static const String home = '/home';
  static const String main = '/main'; // Main navigation with bottom bar
  static const String drop = '/drop';
  static const String leaderboard = '/leaderboard';
  static const String wallet = '/wallet';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String barter = '/barter';
  static const String barterRecipes = '/barter-recipes';
  static const String barterTransactions = '/barter-transactions';
  static const String rewardCenter = '/reward-center';
  static const String dropHistory = '/drop-history';
  static const String settingsDetail = '/settings-detail';
  static const String editProfile = '/edit-profile';
  static const String levels = '/levels';
  static const String achievements = '/achievements';
  static const String activities = '/activities';
  
  // Clean Architecture Routes
  static const String dropClean = '/drop-clean';
  static const String leaderboardClean = '/leaderboard-clean';
  static const String walletClean = '/wallet-clean';
  static const String profileClean = '/profile-clean';
  
  // Demo Routes
  static const String cleanArchitectureDemo = '/clean-architecture-demo';
  
  static const String login = '/signin';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String changePassword = '/change-password';
  static const String details = '/details';
  static const String notifications = '/notifications';
  static const String checkout = '/checkout';
  static const String workshopRegistration = '/workshop-registration';
  static const String subscriptionPlans = '/subscription-plans';
  static const String workshopOwnerHome = '/workshop-owner-home';
  static const String discover = '/discover';
  static const String workshopProfile = '/workshop-profile';
  static const String workshopRatings = '/workshop-ratings';
  static const String fullScreenMap = '/full-screen-map';
  static const String locationPicker = '/location-picker';
  static const String workshopSettings = '/workshopSettings';
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String workshop_editProfile = '/workshop-edit-profile';
  static const String workshop_editWorkHours = '/workshop-edit-work-hours';
  static const String workshop_editSubscription = '/workshop-edit-subscription';
  static const String workshopNotifications = '/workshop-notifications';
  static const String filter = '/filter';
  static const String deleteAccount = '/delete-account';
  static const String paymentWebViewRoute = '/paymentWebView';
}

class AppNavigation {
  AppNavigation._();
  static final _rootNK = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    navigatorKey: _rootNK,
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      // Core Routes
              GoRoute(
                path: Routes.splash,
                builder: (BuildContext context, GoRouterState state) {
                  return const SplashView();
                },
              ),
              GoRoute(
                path: Routes.loginChoice,
                builder: (BuildContext context, GoRouterState state) {
                  return const LoginChoiceScreen();
                },
              ),
              GoRoute(
                path: Routes.login,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<LoginBloc>(),
                    child: const LoginPage(),
                  );
                },
              ),
              GoRoute(
                path: Routes.register,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<SignupBloc>(),
                    child: const RegisterPage(),
                  );
                },
              ),
              GoRoute(
                path: Routes.forgotPassword,
                builder: (BuildContext context, GoRouterState state) {
                  return const ForgotPasswordView();
                },
              ),
              
              // Main Navigation Route (with bottom navigation bar)
              GoRoute(
                path: Routes.main,
                builder: (BuildContext context, GoRouterState state) {
                  return const MainNavigationView();
                },
              ),
              
              // Home Route (standalone - can be accessed directly)
              GoRoute(
                path: Routes.home,
                builder: (BuildContext context, GoRouterState state) {
                  return const HomeScreenView();
                },
              ),
              GoRoute(
                path: Routes.drop,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<DropBloc>()..add(const DropEvent.loadDropSession()),
                    child: const DropView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.leaderboard,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<LeaderboardBloc>(),
                    child: const LeaderboardView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.wallet,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<WalletBloc>()..add(const WalletEvent.loadWallet()),
                    child: const WalletView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.profile,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) =>
                    getIt<ProfileBloc>()
                      ..add(const ProfileEvent.loadProfile()),
                    child: const ProfileView(),
                  );
                }
                ),
              GoRoute(
                path: Routes.settings,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<ProfileBloc>()..add(const ProfileEvent.loadProfile()),
                    child: const SettingsScreen(),
                  );
                },
              ),
              GoRoute(
                path: Routes.settingsDetail,
                builder: (BuildContext context, GoRouterState state) {
                  return const SettingsDetailView();
                },
              ),
              GoRoute(
                path: Routes.editProfile,
                builder: (BuildContext context, GoRouterState state) {
                  // Try to get existing ProfileBloc, otherwise create new one
                  try {
                    final existingBloc = context.read<ProfileBloc>();
                    return BlocProvider.value(
                      value: existingBloc,
                      child: const EditProfileView(),
                    );
                  } catch (e) {
                    // If no ProfileBloc in context, create a new one
                    return BlocProvider(
                      create: (context) => getIt<ProfileBloc>()..add(const ProfileEvent.loadProfile()),
                      child: const EditProfileView(),
                    );
                  }
                },
              ),
              GoRoute(
                path: Routes.levels,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<LevelsBloc>()..add(const LevelsEvent.loadLevels()),
                    child: const LevelsView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.achievements,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<AchievementsBloc>()..add(const AchievementsEvent.loadAchievements()),
                    child: const AchievementsView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.activities,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<ActivitiesBloc>()..add(const ActivitiesEvent.loadActivities()),
                    child: const ActivitiesView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.changePassword,
                builder: (BuildContext context, GoRouterState state) {
                  return const ChangePasswordView();
                },
              ),
              GoRoute(
                path: Routes.barter,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<BarterBloc>()..add(const BarterEvent.loadBarter()),
                    child: const BarterView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.barterRecipes,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<BarterBloc>()..add(const BarterEvent.loadBarter()),
                    child: const BarterRecipesView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.barterTransactions,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<BarterBloc>()..add(const BarterEvent.loadBarter()),
                    child: const BarterTransactionsView(),
                  );
                },
              ),
              GoRoute(
                path: Routes.rewardCenter,
                builder: (BuildContext context, GoRouterState state) {
                  return ChangeNotifierProvider(
                    create: (_) => WalletService(),
                    child: const RewardCenterScreen(),
                  );
                },
              ),
              GoRoute(
                path: Routes.dropHistory,
                builder: (BuildContext context, GoRouterState state) {
                  return BlocProvider(
                    create: (context) => getIt<DropHistoryBloc>()..add(const DropHistoryEvent.loadDropHistory()),
                    child: const DropHistoryView(),
                  );
                },
              ),
      
      
      // Clean Architecture Routes
      GoRoute(
        path: Routes.walletClean,
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => getIt<WalletBloc>(),
            child: const WalletView(),
          );
        },
      ),
      GoRoute(
        path: Routes.leaderboardClean,
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => getIt<LeaderboardBloc>(),
            child: const LeaderboardView(),
          );
        },
      ),
      GoRoute(
        path: Routes.profileClean,
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => getIt<ProfileBloc>(),
            child: const ProfileView(),
          );
        },
      ),
      GoRoute(
        path: Routes.dropClean,
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => getIt<DropBloc>(),
            child: const DropView(),
          );
        },
      ),
      
      // Clean Architecture Demo
      GoRoute(
        path: Routes.cleanArchitectureDemo,
        builder: (BuildContext context, GoRouterState state) {
          return const CleanArchitectureDemo();
        },
      ),
      
      // Catch-all route for unknown paths
      GoRoute(
        path: '/:unknown',
        builder: (BuildContext context, GoRouterState state) {
          return const NotFoundScreen();
        },
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}

class CleanArchitectureDemo extends StatelessWidget {
  const CleanArchitectureDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      appBar: AppBar(
        title: const Text(
          'Clean Architecture Demo',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFFD1913C),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFD1913C), Color(0xFFFFD194)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.architecture,
                    size: 48,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Clean Architecture Demo',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'اختر الشاشة التي تريد عرضها',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Clean Architecture Section
            _buildSectionHeader(
              'Clean Architecture Screens',
              'الشاشات الحديثة',
              Icons.rocket_launch,
              const Color(0xFF4CAF50),
            ),
            
            const SizedBox(height: 16),
            
            _buildScreenCard(
              context,
              'الصفحة الرئيسية',
              'Home Screen',
              'الصفحة الرئيسية مع BLoC و Clean Architecture',
              Icons.home,
              Routes.home,
              const Color(0xFF2196F3),
            ),
            
            _buildScreenCard(
              context,
              'المحفظة',
              'Wallet Screen',
              'إدارة المحفظة مع المعاملات والرصيد',
              Icons.account_balance_wallet,
              Routes.walletClean,
              const Color(0xFF4CAF50),
            ),
            
            _buildScreenCard(
              context,
              'الترتيب',
              'Leaderboard Screen',
              'ترتيب اللاعبين مع الرسوم المتحركة',
              Icons.emoji_events,
              Routes.leaderboardClean,
              const Color(0xFFFF9800),
            ),
            
            _buildScreenCard(
              context,
              'الملف الشخصي',
              'Profile Screen',
              'تعديل الملف الشخصي مع رفع الصور',
              Icons.person,
              Routes.profileClean,
              const Color(0xFF9C27B0),
            ),
            
            _buildScreenCard(
              context,
              'القافلة',
              'Drop Screen',
              'قافلة اليوم مع العد التنازلي والشراء',
              Icons.shopping_bag,
              Routes.dropClean,
              const Color(0xFFE91E63),
            ),
            
            const SizedBox(height: 32),
            
            // Traditional Section
            _buildSectionHeader(
              'Traditional Screens',
              'الشاشات التقليدية',
              Icons.phone_android,
              const Color(0xFF757575),
            ),
            
            const SizedBox(height: 16),
            
            _buildScreenCard(
              context,
              'المحفظة (تقليدي)',
              'Traditional Wallet',
              'المحفظة التقليدية',
              Icons.account_balance_wallet,
              Routes.wallet,
              const Color(0xFF607D8B),
            ),
            
            _buildScreenCard(
              context,
              'الترتيب (تقليدي)',
              'Traditional Leaderboard',
              'الترتيب التقليدي',
              Icons.emoji_events,
              Routes.leaderboard,
              const Color(0xFF607D8B),
            ),
            
            _buildScreenCard(
              context,
              'الملف الشخصي (تقليدي)',
              'Traditional Profile',
              'الملف الشخصي التقليدي',
              Icons.person,
              Routes.profile,
              const Color(0xFF607D8B),
            ),
            
            _buildScreenCard(
              context,
              'القافلة (تقليدي)',
              'Traditional Drop',
              'القافلة التقليدية',
              Icons.shopping_bag,
              Routes.drop,
              const Color(0xFF607D8B),
            ),
            
            const SizedBox(height: 24),
            
            // Back Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.go(Routes.home),
                icon: const Icon(Icons.arrow_back),
                label: const Text('العودة للصفحة الرئيسية'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD1913C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScreenCard(
    BuildContext context,
    String title,
    String subtitle,
    String description,
    IconData icon,
    String route,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: () => context.go(route),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8D6E63),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: color,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
        backgroundColor: const Color(0xFFD1913C),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              '404 - Page Not Found',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
