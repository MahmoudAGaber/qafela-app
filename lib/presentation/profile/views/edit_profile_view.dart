import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/profile_bloc.dart';
import '../viewModel/profile_event.dart';
import '../viewModel/profile_state.dart';
import '../widgets/profile_avatar_editor.dart';
import '../widgets/edit_profile_form.dart';
import '../../common/avatar_image.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late TextEditingController _usernameController;
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  final ImagePicker _imagePicker = ImagePicker();
  dynamic _currentUser;
  bool? _wasUpdating; // Track previous updating state
  File? _selectedAvatar;
  String? _selectedAvatarPath; // For asset avatars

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

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    
    // Load profile if not already loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = context.read<ProfileBloc>();
      final state = bloc.state;
      state.maybeWhen(
        loaded: (user, gameStats, wallet, isUpdating) {
          _currentUser = user;
          _usernameController.text = user.username;
          _fullNameController.text = user.fullName;
          _emailController.text = user.email;
          _phoneController.text = user.phone ?? '';
        },
        orElse: () {
          // Load profile if not loaded
          bloc.add(const ProfileEvent.loadProfile());
        },
      );
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: ColorManager.scaffoldBackground,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: ColorManager.white,
            size: AppSize.s24,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'تعديل الملف',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: ColorManager.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            loaded: (user, gameStats, wallet, isUpdating) {
              if (!isUpdating) {
                // Show success message when update completes
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'تم حفظ التغييرات بنجاح',
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.white,
                      ),
                    ),
                    backgroundColor: ColorManager.success,
                  ),
                );
                // Pop back after successful update
                context.pop();
              }
            },
            error: (message) {
              _showError(message);
            },
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () {
              // Load profile on initial state
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<ProfileBloc>().add(const ProfileEvent.loadProfile());
              });
              return Center(
                child: CircularProgressIndicator(
                  color: ColorManager.primary,
                ),
              );
            },
            loading: () => Center(
              child: CircularProgressIndicator(
                color: ColorManager.primary,
              ),
            ),
            loaded: (user, gameStats, wallet, isUpdating) {
              // Update controllers when user data is loaded
              if (_currentUser != user) {
                _currentUser = user;
                _usernameController.text = user.username;
                _fullNameController.text = user.fullName;
                _emailController.text = user.email;
                _phoneController.text = user.phone ?? '';
              }
              
              // Track previous updating state to detect completion
              if (_wasUpdating == true && !isUpdating) {
                // Update just completed successfully
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'تم حفظ التغييرات بنجاح',
                        style: getRegularStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.white,
                        ),
                      ),
                      backgroundColor: ColorManager.success,
                    ),
                  );
                  context.pop();
                });
              }
              _wasUpdating = isUpdating;
              
              return Stack(
                children: [
                  _buildContent(user),
                  if (isUpdating)
                    Container(
                      color: Colors.black.withOpacity(0.3),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.primary,
                        ),
                      ),
                    ),
                ],
              );
            },
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    message,
                    style: getRegularStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppHeight.s16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ProfileBloc>().add(const ProfileEvent.loadProfile());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.primary,
                    ),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(user) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppWidth.s24),
      child: Column(
        children: [
          // Avatar Editor
          GestureDetector(
            onTap: _showAvatarSelection,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: AppWidth.s120,
                  height: AppHeight.s120,
                  decoration: BoxDecoration(
                    color: ColorManager.backgroundLight,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.secondaryDark,
                      width: 2,
                    ),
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
                                    size: AppSize.s60,
                                    color: ColorManager.secondaryDark,
                                  );
                                },
                              ),
                            )
                          : (user.avatarUrl ?? user.avatar ?? user.profile?.avatarUrl) != null
                              ? ClipOval(
                                  child: AvatarImage(
                                    imagePath: user.avatarUrl ?? user.avatar ?? user.profile?.avatarUrl,
                                    fit: BoxFit.cover,
                                    errorWidget: Icon(
                                      Icons.person,
                                      size: AppSize.s60,
                                      color: ColorManager.secondaryDark,
                                    ),
                                  ),
                                )
                              : Icon(
                                  Icons.person,
                                  size: AppSize.s60,
                                  color: ColorManager.secondaryDark,
                                ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: AppWidth.s40,
                    height: AppHeight.s40,
                    decoration: BoxDecoration(
                      color: ColorManager.primaryLight,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorManager.secondaryDark,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      color: ColorManager.secondaryDark,
                      size: AppSize.s20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: AppHeight.s16),
          
          // Change Picture Text
          GestureDetector(
            onTap: _showAvatarSelection,
            child: Text(
              'تغيير الصورة',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white,
              ),
            ),
          ),
          
          SizedBox(height: AppHeight.s40),
          
          // Edit Form
          EditProfileForm(
            usernameController: _usernameController,
            fullNameController: _fullNameController,
            emailController: _emailController,
            phoneController: _phoneController,
            onSave: () => _saveProfile(),
            onCancel: () => context.pop(),
          ),
        ],
      ),
    );
  }

  void _showAvatarSelection() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: ColorManager.secondaryDark,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.s20),
          ),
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
                padding: EdgeInsets.symmetric(
                  horizontal: AppWidth.s20,
                  vertical: AppHeight.s16,
                ),
                child: Text(
                  'اختر صورة شخصية',
                  style: getBoldStyle(
                    fontSize: FontSize.s20,
                    color: ColorManager.white,
                  ),
                ),
              ),
              Expanded(
                child: DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: ColorManager.primaryLight,
                        unselectedLabelColor: ColorManager.white.withValues(alpha: 0.6),
                        indicatorColor: ColorManager.primaryLight,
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
                                          color: isSelected
                                              ? ColorManager.primaryLight
                                              : ColorManager.white.withValues(alpha: 0.3),
                                          width: isSelected ? 3 : 2,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: ColorManager.primaryLight.withValues(alpha: 0.3),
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
                                              color: ColorManager.darkGrey,
                                              child: Icon(
                                                Icons.person,
                                                color: ColorManager.white,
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
                                              color: ColorManager.primaryLight.withValues(alpha: 0.2),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.camera_alt,
                                              color: ColorManager.primaryLight,
                                            ),
                                          ),
                                          title: Text(
                                            'التقاط صورة',
                                            style: getBoldStyle(
                                              fontSize: FontSize.s16,
                                              color: ColorManager.white,
                                            ),
                                          ),
                                          subtitle: Text(
                                            'استخدم الكاميرا لالتقاط صورة جديدة',
                                            style: getRegularStyle(
                                              fontSize: FontSize.s12,
                                              color: ColorManager.white.withValues(alpha: 0.6),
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
                                              color: ColorManager.primaryLight.withValues(alpha: 0.2),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.photo_library,
                                              color: ColorManager.primaryLight,
                                            ),
                                          ),
                                          title: Text(
                                            'اختيار من المعرض',
                                            style: getBoldStyle(
                                              fontSize: FontSize.s16,
                                              color: ColorManager.white,
                                            ),
                                          ),
                                          subtitle: Text(
                                            'اختر صورة من معرض الصور',
                                            style: getRegularStyle(
                                              fontSize: FontSize.s12,
                                              color: ColorManager.white.withValues(alpha: 0.6),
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
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 800,
      );

      if (pickedFile != null && mounted) {
        setState(() {
          _selectedAvatar = File(pickedFile.path);
          _selectedAvatarPath = null; // Clear asset selection
        });
        // Upload the image
        context.read<ProfileBloc>().add(
          ProfileEvent.uploadAvatar(pickedFile.path),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'حدث خطأ أثناء اختيار الصورة: $e',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white,
              ),
            ),
            backgroundColor: ColorManager.error,
          ),
        );
      }
    }
  }

  void _saveProfile() {
    if (_usernameController.text.isEmpty) {
      _showError('يرجى إدخال اسم المستخدم');
      return;
    }

    if (_fullNameController.text.isEmpty) {
      _showError('يرجى إدخال الاسم الكامل');
      return;
    }

    if (_emailController.text.isEmpty || !_emailController.text.contains('@')) {
      _showError('يرجى إدخال بريد إلكتروني صحيح');
      return;
    }

    // Determine avatar to send:
    // 1. If file selected (_selectedAvatar), use file path for upload
    // 2. If asset selected (_selectedAvatarPath), use asset path (backend will store it)
    // 3. Otherwise, use current avatarUrl to preserve existing avatar
    final avatarPath = _selectedAvatar != null 
        ? _selectedAvatar!.path  // File path for upload
        : (_selectedAvatarPath ?? _currentUser?.avatarUrl ?? _currentUser?.avatar); // Asset path or existing URL

    context.read<ProfileBloc>().add(
      ProfileEvent.updateProfile(
        username: _usernameController.text,
        fullName: _fullNameController.text,
        email: _emailController.text,
        phone: _phoneController.text.isNotEmpty ? _phoneController.text : null,
        avatar: avatarPath, // File path, asset path, or existing avatarUrl
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.white,
          ),
        ),
        backgroundColor: ColorManager.error,
      ),
    );
  }
}

