import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/theme_state.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_option_item.dart';
import '../widgets/settings_toggle_item.dart';
import '../viewModel/theme_bloc.dart';
import '../viewModel/theme_event.dart';

class SettingsDetailView extends StatefulWidget {
  const SettingsDetailView({super.key});

  @override
  State<SettingsDetailView> createState() => _SettingsDetailViewState();
}

class _SettingsDetailViewState extends State<SettingsDetailView> {
  bool notificationsEnabled = false;
  bool soundsEnabled = true;
  String selectedLanguage = 'العربية';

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
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color!,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppWidth.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Application Settings Section
              SettingsSection(
                title: 'التطبيق',
                children: [
                  SettingsOptionItem(
                    icon: Icons.language_rounded,
                    title: 'اللغة',
                    value: selectedLanguage,
                    onTap: () {
                      _showLanguageDialog();
                    },
                  ),
                  
                  SettingsToggleItem(
                    icon: Icons.notifications_rounded,
                    title: 'الإشعارات',
                    value: notificationsEnabled,
                    onChanged: (value) {
                      setState(() {
                        notificationsEnabled = value;
                      });
                    },
                  ),
                  
                  BlocBuilder<ThemeBloc, ThemeState>(
                    builder: (context, themeState) {
                      return SettingsToggleItem(
                        icon: Icons.dark_mode_rounded,
                        title: 'الوضع الليلي',
                        value: themeState.isDark,
                        onChanged: (value) {
                          context.read<ThemeBloc>().add(const ToggleTheme());
                        },
                      );
                    },
                  ),
                  
                  SettingsToggleItem(
                    icon: Icons.volume_up_rounded,
                    title: 'الأصوات',
                    value: soundsEnabled,
                    onChanged: (value) {
                      setState(() {
                        soundsEnabled = value;
                      });
                    },
                  ),
                ],
              ),
              
              // Account Section
              SettingsSection(
                title: 'الحساب',
                children: [
                  SettingsOptionItem(
                    icon: Icons.lock_rounded,
                    title: 'الخصوصية والأمان',
                    onTap: () {
                      // TODO: Navigate to privacy and security
                    },
                  ),
                  
                  SettingsOptionItem(
                    icon: Icons.tune_rounded,
                    title: 'تفضيلات التنبيهات',
                    onTap: () {
                      // TODO: Navigate to notification preferences
                    },
                  ),
                ],
              ),
              
              // Help and Support Section
              SettingsSection(
                title: 'المساعدة والدعم',
                children: [
                  SettingsOptionItem(
                    icon: Icons.help_outline_rounded,
                    title: 'الأسئلة الشائعة',
                    onTap: () {
                      // TODO: Navigate to FAQ
                    },
                  ),
                  
                  SettingsOptionItem(
                    icon: Icons.email_rounded,
                    title: 'تواصل معنا',
                    onTap: () {
                      // TODO: Navigate to contact us
                    },
                  ),
                  
                  SettingsOptionItem(
                    icon: Icons.description_rounded,
                    title: 'الشروط والأحكام',
                    onTap: () {
                      // TODO: Navigate to terms and conditions
                    },
                  ),
                ],
              ),
              
              // App Information Section
              SettingsSection(
                title: 'معلومات التطبيق',
                children: [
                  SettingsOptionItem(
                    icon: Icons.info_outline_rounded,
                    title: 'نسخة التطبيق',
                    value: '1.0.0',
                    showArrow: false,
                  ),
                ],
              ),
              
              SizedBox(height: AppHeight.s32),
              
              // Footer with Logo and Copyright
              Center(
                child: Column(
                  children: [
                    // Camel Logo (using emoji or icon)
                    Text(
                      '🐫',
                      style: TextStyle(fontSize: FontSize.s48),
                    ),
                    SizedBox(height: AppHeight.s16),
                    Text(
                      'صنع بـ ❤️ لعشاق الألعاب والمكاسب',
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: theme.colorScheme.onBackground,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppHeight.s8),
                    Text(
                      'Qafela 2024 ©',
                      style: getRegularStyle(
                        fontSize: FontSize.s12,
                        color: theme.colorScheme.onBackground.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: AppHeight.s32),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: theme.cardTheme.color ?? theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.s20),
          ),
          title: Text(
            'اختر اللغة',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: theme.colorScheme.onSurface,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLanguageOption(dialogContext, 'العربية', 'العربية'),
              SizedBox(height: AppHeight.s8),
              _buildLanguageOption(dialogContext, 'English', 'الإنجليزية'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(BuildContext context, String value, String display) {
    final theme = Theme.of(context);
    final isSelected = selectedLanguage == display;
    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage = display;
        });
        Navigator.of(context).pop();
      },
      child: Container(
        padding: EdgeInsets.all(AppWidth.s16),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.s12),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                display,
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: theme.colorScheme.primary,
                size: AppSize.s20,
              ),
          ],
        ),
      ),
    );
  }
}


