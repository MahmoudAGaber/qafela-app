import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qafela/presentation/common/components.dart';
import 'package:qafela/presentation/resources/color_manager.dart';
import 'package:qafela/presentation/resources/font_manager.dart';
import 'package:qafela/presentation/resources/routes.dart';
import 'package:qafela/presentation/resources/style_manager.dart';
import 'package:qafela/presentation/resources/values_manager.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailOrUsernameController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailOrUsernameController.dispose();
    super.dispose();
  }

  Future<void> _handleSendResetLink() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
      _emailSent = true;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم إرسال رابط إعادة تعيين كلمة المرور'),
          backgroundColor: ColorManager.success,
        ),
      );
    }
  }

  String? _validateEmailOrUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الرجاء إدخال البريد الإلكتروني أو اسم المستخدم';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorManager.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'نسيت كلمة المرور',
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.textPrimary,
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
                
                // Icon
                Center(
                  child: Container(
                    width: AppWidth.s100,
                    height: AppHeight.s100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: ColorManager.goldGradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: ColorManager.primary.withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.lock_reset,
                      size: 50,
                      color: ColorManager.white,
                    ),
                  ),
                ),
                SizedBox(height: AppHeight.s32),

                // Title
                Text(
                  'إعادة تعيين كلمة المرور',
                  textAlign: TextAlign.center,
                  style: getBoldStyle(
                    fontSize: FontSize.s24,
                    color: ColorManager.textPrimary,
                  ),
                ),
                SizedBox(height: AppHeight.s12),
                Text(
                  _emailSent
                      ? 'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني'
                      : 'أدخل بريدك الإلكتروني أو اسم المستخدم وسنرسل لك رابط لإعادة تعيين كلمة المرور',
                  textAlign: TextAlign.center,
                  style: getRegularStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.textSecondary,
                  ),
                ),
                SizedBox(height: AppHeight.s48),

                if (!_emailSent) ...[
                  // Email or Username Field
                  Text(
                    'البريد الإلكتروني أو اسم المستخدم',
                    style: getMediumStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppHeight.s8),
                  GenericTextFormField(
                    controller: _emailOrUsernameController,
                    hintText: 'أدخل البريد الإلكتروني أو اسم المستخدم',
                    keyboardType: TextInputType.text,
                    prefixIcon: Icon(
                      Icons.alternate_email,
                      color: ColorManager.primary,
                    ),
                    validator: _validateEmailOrUsername,
                    textColor: ColorManager.textPrimary,
                  ),
                  SizedBox(height: AppHeight.s32),

                  // Send Reset Link Button
                  SizedBox(
                    height: AppHeight.s50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleSendResetLink,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
                        foregroundColor: ColorManager.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.s12),
                        ),
                        elevation: 4,
                        shadowColor: ColorManager.primary.withValues(alpha: 0.4),
                      ),
                      child: _isLoading
                          ? SizedBox(
                              height: AppHeight.s24,
                              width: AppWidth.s24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(ColorManager.white),
                              ),
                            )
                          : Text(
                              'إرسال رابط إعادة التعيين',
                              style: getBoldStyle(
                                fontSize: FontSize.s16,
                                color: ColorManager.white,
                              ),
                            ),
                    ),
                  ),
                ] else ...[
                  // Success State
                  Container(
                    padding: EdgeInsets.all(AppWidth.s20),
                    decoration: BoxDecoration(
                      color: ColorManager.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.s12),
                      border: Border.all(
                        color: ColorManager.success,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: ColorManager.success,
                          size: 60,
                        ),
                        SizedBox(height: AppHeight.s16),
                        Text(
                          'تم الإرسال بنجاح!',
                          style: getBoldStyle(
                            fontSize: FontSize.s18,
                            color: ColorManager.success,
                          ),
                        ),
                        SizedBox(height: AppHeight.s8),
                        Text(
                          'تحقق من بريدك الإلكتروني واتبع التعليمات لإعادة تعيين كلمة المرور',
                          textAlign: TextAlign.center,
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppHeight.s32),
                  SizedBox(
                    height: AppHeight.s50,
                    child: ElevatedButton(
                      onPressed: () {
                        context.go(Routes.login);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
                        foregroundColor: ColorManager.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.s12),
                        ),
                        elevation: 4,
                        shadowColor: ColorManager.primary.withValues(alpha: 0.4),
                      ),
                      child: Text(
                        'العودة لتسجيل الدخول',
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ),
                ],
                SizedBox(height: AppHeight.s24),

                // Back to Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'تذكرت كلمة المرور؟ ',
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.textSecondary,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.go(Routes.login);
                      },
                      child: Text(
                        'تسجيل الدخول',
                        style: getBoldStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.primary,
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
  }
}

