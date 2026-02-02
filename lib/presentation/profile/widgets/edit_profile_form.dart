import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class EditProfileForm extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const EditProfileForm({
    super.key,
    required this.usernameController,
    required this.fullNameController,
    required this.emailController,
    required this.phoneController,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Username Field
        _buildTextField(
          label: 'اسم المستخدم',
          controller: usernameController,
          icon: Icons.person_outline_rounded,
          keyboardType: TextInputType.text,
        ),
        
        SizedBox(height: AppHeight.s20),
        
        // Full Name Field
        _buildTextField(
          label: 'الاسم الكامل',
          controller: fullNameController,
          icon: Icons.badge_outlined,
          keyboardType: TextInputType.name,
        ),
        
        SizedBox(height: AppHeight.s20),
        
        // Email Field
        _buildTextField(
          label: 'البريد الإلكتروني',
          controller: emailController,
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        
        SizedBox(height: AppHeight.s20),
        
        // Phone Field
        _buildTextField(
          label: 'رقم الهاتف',
          controller: phoneController,
          icon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
        ),
        
        SizedBox(height: AppHeight.s32),
        
        // Save Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primaryLight,
              foregroundColor: ColorManager.secondaryDark,
              padding: EdgeInsets.symmetric(vertical: AppHeight.s16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.s16),
              ),
              elevation: 0,
            ),
            child: Text(
              'حفظ التغييرات',
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.secondaryDark,
              ),
            ),
          ),
        ),
        
        SizedBox(height: AppHeight.s12),
        
        // Cancel Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onCancel,
            style: OutlinedButton.styleFrom(
              backgroundColor: ColorManager.secondaryDark,
              side: BorderSide.none,
              padding: EdgeInsets.symmetric(vertical: AppHeight.s16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.s16),
              ),
            ),
            child: Text(
              'إلغاء',
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.primaryLight,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.primaryLight,
          ),
        ),
        SizedBox(height: AppHeight.s8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.primaryLight,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: ColorManager.secondaryDark,
            prefixIcon: Icon(
              icon,
              color: ColorManager.primaryLight,
              size: AppSize.s20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.s16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.s16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.s16),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppWidth.s16,
              vertical: AppHeight.s16,
            ),
          ),
        ),
      ],
    );
  }
}

