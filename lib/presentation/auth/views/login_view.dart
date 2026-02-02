import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qafela/data/network/requests.dart';
import 'package:qafela/presentation/auth/viewModel/login/login_bloc.dart';
import 'package:qafela/presentation/auth/viewModel/login/login_event.dart';
import 'package:qafela/presentation/auth/viewModel/login/login_state.dart';
import 'package:qafela/presentation/user/viewModel/user_bloc.dart';
import 'package:qafela/presentation/user/viewModel/user_event.dart';
import 'package:qafela/presentation/common/components.dart';
import 'package:qafela/presentation/resources/color_manager.dart';
import 'package:qafela/presentation/resources/font_manager.dart';
import 'package:qafela/presentation/resources/routes.dart';
import 'package:qafela/presentation/resources/style_manager.dart';
import 'package:qafela/presentation/resources/values_manager.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameOrEmailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameOrEmailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final request = LoginRequest(
      usernameOrEmail: _usernameOrEmailController.text.trim(),
      password: _passwordController.text,
    );

    context.read<LoginBloc>().add(LoginEvent.login(request));
  }

  String? _validateUsernameOrEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الرجاء إدخال اسم المستخدم أو البريد الإلكتروني';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء إدخال كلمة المرور';
    }
    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (user) {
            // Update UserBloc with the logged-in user
            context.read<UserBloc>().add(const UserEvent.getUser());
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم تسجيل الدخول بنجاح'),
                backgroundColor: ColorManager.success,
              ),
            );
            context.go(Routes.main);
          },
          error: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: ColorManager.error,
              ),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state is Loading;
        return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'تسجيل الدخول',
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppWidth.s20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: AppHeight.s40),
                
                // Welcome Text
                Text(
                  'مرحباً بعودتك!',
                  textAlign: TextAlign.center,
                  style: getBoldStyle(
                    fontSize: FontSize.s24,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                Text(
                  'سجل دخولك للاستمرار في مغامرتك',
                  textAlign: TextAlign.center,
                  style: getRegularStyle(
                    fontSize: FontSize.s16,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: AppHeight.s48),

                // Username or Email Field
                Text(
                  'اسم المستخدم أو البريد الإلكتروني',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                GenericTextFormField(
                  controller: _usernameOrEmailController,
                  hintText: 'أدخل اسم المستخدم أو البريد الإلكتروني',
                  keyboardType: TextInputType.text,
                  prefixIcon: Icon(
                    Icons.person_outline,
                    color: theme.colorScheme.primary,
                  ),
                  validator: _validateUsernameOrEmail,
                  textColor: theme.colorScheme.onSurface,
                ),
                SizedBox(height: AppHeight.s20),

                // Password Field
                Text(
                  'كلمة المرور',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                GenericTextFormField(
                  controller: _passwordController,
                  hintText: 'أدخل كلمة المرور',
                  isPassword: true,
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: theme.colorScheme.primary,
                  ),
                  validator: _validatePassword,
                  textColor: theme.colorScheme.onSurface,
                ),
                SizedBox(height: AppHeight.s12),

                // Forgot Password
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      context.push(Routes.forgotPassword);
                    },
                    child: Text(
                      'نسيت كلمة المرور؟',
                      style: getMediumStyle(
                        fontSize: FontSize.s14,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppHeight.s32),

                // Login Button
                SizedBox(
                  height: AppHeight.s50,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.s12),
                      ),
                      elevation: 4,
                      shadowColor: theme.colorScheme.primary.withValues(alpha: 0.4),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: AppHeight.s24,
                            width: AppWidth.s24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.onPrimary),
                            ),
                          )
                        : Text(
                            'تسجيل الدخول',
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: AppHeight.s24),

                // Divider
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: theme.colorScheme.surface.withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                      child: Text(
                        'أو',
                        style: getRegularStyle(
                          fontSize: FontSize.s14,
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: theme.colorScheme.surface.withValues(alpha: 0.3),
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHeight.s24),

                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'ليس لديك حساب؟ ',
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.push(Routes.register);
                      },
                      child: Text(
                        'إنشاء حساب جديد',
                        style: getBoldStyle(
                          fontSize: FontSize.s14,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHeight.s32),
              ],
            ),
          ),
        ),
      ),
        );
      },
    );
  }
}
