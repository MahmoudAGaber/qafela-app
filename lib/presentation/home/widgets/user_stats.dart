import 'package:flutter/material.dart';
import 'package:qafela/presentation/resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../common/avatar_image.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class UserStats extends StatefulWidget {
  final String username;
  final int points;
  final int localRank;
  final int level;
  final String? avatar;

  const UserStats({
    super.key,
    required this.username,
    required this.points,
    required this.localRank,
    required this.level,
    this.avatar,
  });

  @override
  State<UserStats> createState() => _UserStatsState();
}

class _UserStatsState extends State<UserStats> {
  bool _showBalance = false;
  final double currentBalance = 2500.0;

  void _toggleBalance() {
    setState(() {
      _showBalance = !_showBalance;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Level Box (Left)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppWidth.s16,
              vertical: AppHeight.s12,
            ),
            decoration: BoxDecoration(
              color: ColorManager.secondaryDark,
              borderRadius: BorderRadius.circular(AppRadius.s12),
            ),
            child: Column(
              children: [
                Text(
                  "المستوى",
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white,
                  ),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  "${widget.level.toString().padLeft(2, '0')}",
                  style: getBoldStyle(
                    fontSize: FontSize.s24,
                    color: ColorManager.white,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // User Info (Center)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "مرحباً بك،",
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.textSecondary,
                  ),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  widget.username,
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: ColorManager.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppHeight.s8),
                Row(
                  children: [
                    Image.asset(
                      ImageAssets.points,
                     height: 25,
                     width: 25,
                     // color: ColorManager.primary,
                     // size: AppSize.s18,
                    ),
                    SizedBox(width: AppWidth.s4),
                    Text(
                      "${widget.points.toString().replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (Match m) => '${m[1]},',
                      )} نقطة",
                      style: getBoldStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.textPrimary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Avatar with rank overlay (Right)
          Stack(
            clipBehavior: Clip.none,
            children: [
              widget.avatar != null
                  ? ClipOval(
                      child: AvatarImage(
                        imagePath: widget.avatar,
                        size: AppWidth.s28 * 2,
                        fit: BoxFit.cover,
                        errorWidget: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(50),
                          child: Image.asset(
                            "assets/avatars/avatar_5.jpeg",
                          ),
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: AppWidth.s28,
                      backgroundColor: ColorManager.background,
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(50),
                        child: Image.asset(
                          "assets/avatars/avatar_5.jpeg",
                        ),
                      ),
                    ),
              Positioned(
                bottom: -AppHeight.s2,
                right: -AppWidth.s2,
                child: Container(
                  width: AppWidth.s24,
                  height: AppHeight.s24,
                  decoration: BoxDecoration(
                    color: ColorManager.secondaryDark,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.white,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "${widget.localRank}",
                      style: getBoldStyle(
                        fontSize: FontSize.s10,
                        color: ColorManager.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarFallback() {
    return Center(
      child: Text(
        widget.username.isNotEmpty ? widget.username[0].toUpperCase() : '?',
        style: getBoldStyle(
          fontSize: FontSize.s24,
          color: ColorManager.white,
        ),
      ),
    );
  }
}








