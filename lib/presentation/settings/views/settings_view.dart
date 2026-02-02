import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../profile/viewModel/profile_bloc.dart';
import '../../profile/viewModel/profile_event.dart';
import '../../profile/viewModel/profile_state.dart';
import '../widgets/profile_header_card.dart';
import '../widgets/settings_menu_item.dart';
import '../../../app/di.dart';
import '../../../app/app_prefs.dart';
import '../../../presentation/resources/routes.dart';
import '../../../presentation/user/viewModel/user_bloc.dart';
import '../../../presentation/user/viewModel/user_event.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String appVersion = '1.0.2';
  String buildNumber = '405';

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    // Using default values for now
    // If package_info_plus is needed, add it to pubspec.yaml
    setState(() {
      appVersion = '1.0.2';
      buildNumber = '405';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'الإعدادات',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final user = state.maybeWhen(
            loaded: (user, gameStats, wallet, isUpdating) => user,
            orElse: () => null,
          );

          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppWidth.s16),
                    child: Column(
                      children: [
                        // Profile Header Card
                        ProfileHeaderCard(
                          avatar: user?.avatar,
                          name: user?.username ?? 'المستخدم',
                          onTap: () {
                            // Navigate to edit profile
                            context.push('/edit-profile');
                          },
                        ),
                        
                        SizedBox(height: AppHeight.s8),
                        
                        // Menu Items
                        SettingsMenuItem(
                          icon: Icons.star_rounded,
                          iconBackgroundColor: ColorManager.primaryLight,
                          title: 'المستويات',
                          subtitle: 'تقدمك والنقاط المكتسبة',
                          onTap: () {
                            context.push('/levels');
                          },
                        ),
                        
                        SettingsMenuItem(
                          icon: Icons.emoji_events_rounded,
                          iconBackgroundColor: ColorManager.purple,
                          title: 'الإنجازات',
                          subtitle: 'الجوائز والأوسمة التي جمعتها',
                          showNotificationDot: true,
                          onTap: () {
                            context.push('/achievements');
                          },
                        ),
                        
                        SettingsMenuItem(
                          icon: Icons.history_rounded,
                          iconBackgroundColor: ColorManager.success,
                          title: 'النشاطات',
                          subtitle: 'سجل رحلاتك ومشاركاتك',
                          onTap: () {
                            context.push('/activities');
                          },
                        ),
                        
                        SettingsMenuItem(
                          icon: Icons.settings_rounded,
                          iconBackgroundColor: ColorManager.info,
                          title: 'الإعدادات',
                          subtitle: 'اللغة، التنبيهات، والخصوصية',
                          onTap: () {
                            context.push('/settings-detail');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Logout Button
                Padding(
                  padding: EdgeInsets.all(AppWidth.s16),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _showLogoutDialog(context);
                          },
                          icon: Icon(
                            Icons.logout_rounded,
                            color: ColorManager.error,
                            size: AppSize.s20,
                          ),
                          label: Text(
                            'تسجيل الخروج',
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: ColorManager.error,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.surface,
                            foregroundColor: ColorManager.error,
                            padding: EdgeInsets.symmetric(
                              vertical: AppHeight.s16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppRadius.s16),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: AppHeight.s8),
                      
                      // Version Info
                      Text(
                        'v$appVersion (Build $buildNumber)',
                        style: getRegularStyle(
                          fontSize: FontSize.s12,
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        final dialogTheme = Theme.of(context);
        return AlertDialog(
          backgroundColor: dialogTheme.cardTheme.color ?? dialogTheme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.s20),
          ),
          title: Text(
            'تسجيل الخروج',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: dialogTheme.colorScheme.onSurface,
            ),
          ),
          content: Text(
            'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: dialogTheme.colorScheme.onSurface,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'إلغاء',
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: dialogTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                // Remove tokens and user data
                try {
                  final appPrefs = getIt<AppPrefs>();
                  await appPrefs.clearUserData();
                  
                  // Dispatch logout event to UserBloc if available
                  try {
                    final userBloc = getIt<UserBloc>();
                    userBloc.add(const UserEvent.logout());
                  } catch (e) {
                    // UserBloc might not be available, that's okay
                  }
                  
                  // Navigate to sign in screen
                  if (context.mounted) {
                    context.go(Routes.login);
                  }
                } catch (e) {
                  // Even if there's an error, navigate to sign in
                  if (context.mounted) {
                    context.go(Routes.login);
                  }
                }
              },
              child: Text(
                'تسجيل الخروج',
                style: getBoldStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.error,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
