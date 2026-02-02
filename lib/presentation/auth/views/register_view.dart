import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qafela/data/network/requests.dart';
import 'package:qafela/presentation/auth/viewModel/signup/signup_bloc.dart';
import 'package:qafela/presentation/auth/viewModel/signup/signup_event.dart';
import 'package:qafela/presentation/auth/viewModel/signup/signup_state.dart';
import 'package:qafela/presentation/user/viewModel/user_bloc.dart';
import 'package:qafela/presentation/user/viewModel/user_event.dart';
import 'package:qafela/presentation/common/components.dart';
import 'package:qafela/presentation/resources/color_manager.dart';
import 'package:qafela/presentation/resources/font_manager.dart';
import 'package:qafela/presentation/resources/regex_manager.dart';
import 'package:qafela/presentation/resources/routes.dart';
import 'package:qafela/presentation/resources/style_manager.dart';
import 'package:qafela/presentation/resources/values_manager.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  
  File? _selectedAvatar;
  String? _selectedAvatarPath; // For asset avatars
  String _selectedCountryCode = '+971'; // Default to UAE
  final ImagePicker _picker = ImagePicker();

  // List of available avatar assets
  final List<String> _avatarAssets = [
    'assets/avatars/avatar_1.jpeg',
    'assets/avatars/avatar_2.jpeg',
    'assets/avatars/avatar_3.jpeg',
    'assets/avatars/avatar_4.jpeg',
    'assets/avatars/avatar_5.jpeg',
    'assets/avatars/avatar_6.jpeg',
    'assets/avatars/avatar_7.jpeg',
    'assets/avatars/avatar_8.jpeg',
  ];

  // Common country codes for the region
  final Map<String, String> _countryCodes = {
    '+971': '🇦🇪 UAE',
    '+966': '🇸🇦 KSA',
    '+965': '🇰🇼 Kuwait',
    '+974': '🇶🇦 Qatar',
    '+973': '🇧🇭 Bahrain',
    '+968': '🇴🇲 Oman',
    '+20': '🇪🇬 Egypt',
    '+962': '🇯🇴 Jordan',
    '+961': '🇱🇧 Lebanon',
    '+212': '🇲🇦 Morocco',
  };

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showAvatarSelection() {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: theme.cardTheme.color ?? theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppHeight.s10),
                child: Center(
                  child: Container(
                    width: AppWidth.s40,
                    height: AppSize.s4,
                    decoration: BoxDecoration(
                      color: ColorManager.grey,
                      borderRadius: BorderRadius.circular(AppRadius.s2),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppWidth.s20, vertical: AppHeight.s16),
                child: Text(
                  'اختر صورة شخصية',
                  style: getBoldStyle(
                    fontSize: FontSize.s20,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Expanded(
                child: DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: theme.colorScheme.primary,
                        unselectedLabelColor: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        indicatorColor: theme.colorScheme.primary,
                        tabs: [
                          Tab(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image, size: 20),
                                SizedBox(width: AppWidth.s8),
                                Text('الصور المتاحة'),
                              ],
                            ),
                          ),
                          Tab(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt, size: 20),
                                SizedBox(width: AppWidth.s8),
                                Text('الكاميرا/المعرض'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            // Predefined Avatars Grid
                            Padding(
                              padding: EdgeInsets.all(AppWidth.s16),
                              child: GridView.builder(
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  crossAxisSpacing: AppWidth.s12,
                                  mainAxisSpacing: AppHeight.s12,
                                  childAspectRatio: 1,
                                ),
                                itemCount: _avatarAssets.length,
                                itemBuilder: (context, index) {
                                  final avatarPath = _avatarAssets[index];
                                  final isSelected = _selectedAvatarPath == avatarPath && _selectedAvatar == null;
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedAvatarPath = avatarPath;
                                        _selectedAvatar = null; // Clear file selection
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surface.withValues(alpha: 0.3),
                                          width: isSelected ? 3 : 2,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                                                  blurRadius: 8,
                                                  spreadRadius: 2,
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: ClipOval(
                                        child: Image.asset(
                                          avatarPath,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: theme.colorScheme.surface.withValues(alpha: 0.5),
                                              child: Icon(
                                                Icons.person,
                                                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            // Camera/Gallery Options
                            Padding(
                              padding: EdgeInsets.all(AppWidth.s16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: ListView(
                                      children: [
                                        ListTile(
                                          leading: Container(
                                            width: AppWidth.s50,
                                            height: AppHeight.s50,
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.camera_alt, color: theme.colorScheme.primary),
                                          ),
                                          title: Text(
                                            'التقاط صورة',
                                            style: getMediumStyle(
                                              fontSize: FontSize.s16,
                                              color: theme.colorScheme.onSurface,
                                            ),
                                          ),
                                          subtitle: Text(
                                            'استخدم الكاميرا لالتقاط صورة جديدة',
                                            style: getRegularStyle(
                                              fontSize: FontSize.s12,
                                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                            ),
                                          ),
                                          onTap: () {
                                            Navigator.pop(context);
                                            _pickImage(ImageSource.camera);
                                          },
                                        ),
                                        SizedBox(height: AppHeight.s16),
                                        ListTile(
                                          leading: Container(
                                            width: AppWidth.s50,
                                            height: AppHeight.s50,
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.photo_library, color: theme.colorScheme.primary),
                                          ),
                                          title: Text(
                                            'اختيار من المعرض',
                                            style: getMediumStyle(
                                              fontSize: FontSize.s16,
                                              color: theme.colorScheme.onSurface,
                                            ),
                                          ),
                                          subtitle: Text(
                                            'اختر صورة من معرض الصور',
                                            style: getRegularStyle(
                                              fontSize: FontSize.s12,
                                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                            ),
                                          ),
                                          onTap: () {
                                            Navigator.pop(context);
                                            _pickImage(ImageSource.gallery);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 800,
      );
      
      if (pickedFile != null && mounted) {
        setState(() {
          _selectedAvatar = File(pickedFile.path);
          _selectedAvatarPath = null; // Clear asset selection
        });
      }
    } catch (e) {
      if (mounted) {
        final theme = Theme.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ في اختيار الصورة: $e'),
            backgroundColor: ColorManager.error,
          ),
        );
      }
    }
  }

  void _showCountryCodePicker() {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.cardTheme.color ?? theme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppHeight.s10),
                child: Center(
                  child: Container(
                    width: AppWidth.s40,
                    height: AppSize.s4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(AppRadius.s2),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppWidth.s16, vertical: AppHeight.s10),
                child: Text(
                  'اختر رمز الدولة',
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _countryCodes.length,
                  itemBuilder: (context, index) {
                    final entry = _countryCodes.entries.elementAt(index);
                    final isSelected = entry.key == _selectedCountryCode;
                    return ListTile(
                      leading: Text(
                        entry.value.split(' ').first,
                        style: TextStyle(fontSize: FontSize.s24),
                      ),
                      title: Text(
                        entry.value,
                        style: getMediumStyle(
                          fontSize: FontSize.s16,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(Icons.check_circle, color: theme.colorScheme.primary)
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedCountryCode = entry.key;
                        });
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: AppHeight.s10),
            ],
          ),
        ),
      ),
    );
  }

  void _handleRegister() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final request = RegisterRequest(
      username: _usernameController.text.trim(),
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      countryCode: _selectedCountryCode,
      phoneNumber: _phoneController.text.trim(),
      password: _passwordController.text,
      avatar: _selectedAvatar?.path ?? _selectedAvatarPath,
    );

    context.read<SignupBloc>().add(SignupEvent.signup(request));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocConsumer<SignupBloc, SignupState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (user) {
            // Update UserBloc with the registered user
            context.read<UserBloc>().add(const UserEvent.getUser());
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم إنشاء الحساب بنجاح'),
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
            color: theme.iconTheme.color ?? theme.colorScheme.onSurface,
            size: AppSize.s24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'إنشاء حساب جديد',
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
                SizedBox(height: AppHeight.s20),
                
                // Avatar Selection
                Column(
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: _showAvatarSelection,
                        child: Stack(
                          children: [
                            Container(
                              width: AppWidth.s120,
                              height: AppHeight.s120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    theme.colorScheme.primary,
                                    theme.colorScheme.primary.withValues(alpha: 0.8),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: _selectedAvatar != null
                                  ? ClipOval(
                                      child: Image.file(
                                        _selectedAvatar!,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : _selectedAvatarPath != null
                                      ? ClipOval(
                                          child: Image.asset(
                                            _selectedAvatarPath!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.person,
                                                size: 60,
                                                color: theme.colorScheme.onPrimary,
                                              );
                                            },
                                          ),
                                        )
                                      : Icon(
                                          Icons.person,
                                          size: 60,
                                          color: theme.colorScheme.onPrimary,
                                        ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: AppWidth.s36,
                                height: AppHeight.s36,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: theme.scaffoldBackgroundColor,
                                    width: 3,
                                  ),
                                ),
                                child: Icon(
                                  Icons.edit,
                                  color: theme.colorScheme.onPrimary,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppHeight.s8),
                    Text(
                      (_selectedAvatar != null || _selectedAvatarPath != null)
                          ? 'اضغط لتغيير الصورة الشخصية'
                          : 'اضغط لاختيار صورة شخصية',
                      textAlign: TextAlign.center,
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHeight.s32),

                // Name Field
                Text(
                  'الاسم الكامل',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                GenericTextFormField(
                  controller: _nameController,
                  hintText: 'أدخل اسمك الكامل',
                  prefixIcon: Icon(Icons.person_outline, color: theme.colorScheme.primary),
                  textColor: theme.colorScheme.onSurface,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'الرجاء إدخال الاسم';
                    }
                    if (value.trim().length < 3) {
                      return 'الاسم يجب أن يكون 3 أحرف على الأقل';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppHeight.s20),

                // Username Field
                Text(
                  'اسم المستخدم',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                GenericTextFormField(
                  controller: _usernameController,
                  hintText: 'أدخل اسم المستخدم',
                  prefixIcon: Icon(Icons.alternate_email, color: theme.colorScheme.primary),
                  textColor: theme.colorScheme.onSurface,
                  inputFormatter: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'الرجاء إدخال اسم المستخدم';
                    }
                    if (value.trim().length < 3) {
                      return 'اسم المستخدم يجب أن يكون 3 أحرف على الأقل';
                    }
                    if (value.trim().length > 20) {
                      return 'اسم المستخدم يجب أن يكون أقل من 20 حرف';
                    }
                    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value.trim())) {
                      return 'اسم المستخدم يمكن أن يحتوي على أحرف إنجليزية وأرقام و _ فقط';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppHeight.s20),

                // Email Field
                Text(
                  'البريد الإلكتروني',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                GenericTextFormField(
                  controller: _emailController,
                  hintText: 'example@email.com',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icon(Icons.email_outlined, color: theme.colorScheme.primary),
                  textColor: theme.colorScheme.onSurface,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'الرجاء إدخال البريد الإلكتروني';
                    }
                    if (!RegexManager.emailRegex.hasMatch(value)) {
                      return 'البريد الإلكتروني غير صحيح';
                    }
                    return null;
                  },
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
                  prefixIcon: Icon(Icons.lock_outline, color: theme.colorScheme.primary),
                  textColor: theme.colorScheme.onSurface,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال كلمة المرور';
                    }
                    if (value.length < 6) {
                      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppHeight.s20),

                // Phone Number with Country Code
                Text(
                  'رقم الهاتف',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s8),
                Row(
                  children: [
                    // Country Code Selector
                    GestureDetector(
                      onTap: _showCountryCodePicker,
                      child: Container(
                        width: AppWidth.s100,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s12,
                          vertical: AppHeight.s16,
                        ),
                        decoration: BoxDecoration(
                          color: theme.cardTheme.color ?? theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(AppRadius.s12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedCountryCode,
                              style: getMediumStyle(
                                fontSize: FontSize.s16,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: AppWidth.s12),
                    // Phone Number Field
                    Expanded(
                      child: GenericTextFormField(
                        controller: _phoneController,
                        hintText: '5XX XXX XXX',
                        keyboardType: TextInputType.phone,
                        prefixIcon: Icon(Icons.phone_outlined, color: theme.colorScheme.primary),
                        textColor: theme.colorScheme.onSurface,
                        inputFormatter: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'الرجاء إدخال رقم الهاتف';
                          }
                          if (value.length < 8) {
                            return 'رقم الهاتف يجب أن يكون 8 أرقام على الأقل';
                          }
                          if (!RegexManager.phoneRegex.hasMatch(value)) {
                            return 'رقم الهاتف غير صحيح';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHeight.s32),

                // Register Button
                SizedBox(
                  height: AppHeight.s50,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _handleRegister,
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
                            'إنشاء الحساب',
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: AppHeight.s16),

                // Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'لديك حساب بالفعل؟ ',
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        'تسجيل الدخول',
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
