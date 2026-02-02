import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../app/app_prefs.dart';
import '../../../app/di.dart';
import '../../resources/routes.dart';
import '../../user/viewModel/user_bloc.dart';
import '../../user/viewModel/user_event.dart';
import '../../user/viewModel/user_state.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _checkAuthentication();
  }

  Future<void> _checkAuthentication() async {
    // Wait a bit for splash screen display
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;
    
    final appPrefs = getIt<AppPrefs>();
    final isLoggedIn = appPrefs.isLoggedIn();
    
    if (isLoggedIn) {
      // User is logged in, fetch fresh user data and navigate to main screen
      final userBloc = context.read<UserBloc>();
      userBloc.add(const UserEvent.getUser());
      
      // Wait for user data to load or timeout after 3 seconds
      await Future.any([
        userBloc.stream.firstWhere(
          (state) => state is Loaded || state is Error,
          orElse: () => const UserState.error('Timeout'),
        ),
        Future.delayed(const Duration(seconds: 3)),
      ]);
      
      if (mounted) {
        context.go(Routes.main);
      }
    } else {
      // User is not logged in, navigate to login choice
      if (mounted) {
        context.go(Routes.loginChoice);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          "assets/images/logo.png",
          width: 300,
          height: 300,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
