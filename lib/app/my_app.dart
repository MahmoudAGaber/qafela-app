import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// App layer
import 'bloc_providers.dart';
import 'app_const.dart';

// Presentation resources
import '../presentation/resources/theme_manager.dart';
import '../presentation/settings/viewModel/theme_bloc.dart';
import '../presentation/settings/viewModel/theme_state.dart';

// Routes
import '../presentation/resources/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBlocProviders(
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          // Listen to theme changes and rebuild the entire app when theme changes
          return BlocBuilder<ThemeBloc, ThemeState>(
            buildWhen: (previous, current) => previous.isDark != current.isDark,
            builder: (context, themeState) {
              return MaterialApp.router(
                title: AppConst.appName,
                debugShowCheckedModeBanner: false,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                // Provide both light and dark themes
                theme: getLightTheme(),
                darkTheme: getDarkTheme(),
                // Switch between themes based on state
                themeMode: themeState.isDark ? ThemeMode.dark : ThemeMode.light,
                routerConfig: AppNavigation.router,
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      textScaler: const TextScaler.linear(1.0), // Disable text scaling
                    ),
                    child: child!,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

