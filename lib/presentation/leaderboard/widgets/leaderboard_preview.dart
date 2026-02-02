import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qafela/presentation/resources/style_manager.dart';
import '../../../domain/models/leaderboard_entry.dart';
import '../../../app/app_const.dart';
import '../../resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/routes.dart';
import '../../common/avatar_image.dart';

class LeaderboardPreview extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  final int? currentUserRank;
  final int? currentUserPoints;
  final String? currentUserName;
  final String? currentUserId;

  const LeaderboardPreview({
    super.key,
    required this.entries,
    this.currentUserRank,
    this.currentUserPoints,
    this.currentUserName,
    this.currentUserId,
  });

  Widget _getRankIcon(int rank) {
    // All ranks just show the number in text
    return Container(
      width: AppWidth.s24,
      height: AppHeight.s24,
      decoration: BoxDecoration(
        color: Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          "$rank",
          style: getBoldStyle(
            fontSize: FontSize.s14,
            color: rank == 1 ? ColorManager.primaryLight : ColorManager.white,
          ),
        ),
      ),
    );
  }

  String _getAvatarUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    // If already a full URL, return as is
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }
    // If it's a relative path, convert to full network URL
    if (path.startsWith('/')) {
      return '${AppConst.baseServerUrl}$path';
    }
    if (path.startsWith('assets/')) {
      return '${AppConst.baseServerUrl}/$path';
    }
    // Default: prepend base server URL
    return '${AppConst.baseServerUrl}/$path';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with View All
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // View All Button
              InkWell(
                onTap: () => context.push(Routes.leaderboard),
                borderRadius: BorderRadius.circular(AppRadius.s8),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppWidth.s12,
                    vertical: AppHeight.s6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "عرض الكل",
                        style: getBoldStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.primaryLight,
                        ),
                      ),
                      SizedBox(width: AppWidth.s4),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: AppSize.s12,
                        color: ColorManager.primaryLight,
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                "لائحة المتصدرين",
                style: getBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
          SizedBox(height: AppHeight.s16),

          // Leaderboard Entries
          ...entries.take(3).map((entry) {
            // Check if this entry is the current user by comparing userId
            final isCurrentUserEntry = currentUserId != null && 
                entry.userId.isNotEmpty && 
                entry.userId == currentUserId;
            return _buildLeaderboardRow(
              rank: entry.rank,
              username: entry.username, // Display name (fullName or username)
              points: entry.points,
              avatar: entry.avatar,
              isCurrentUser: isCurrentUserEntry,
            );
          }),

          // Current User Rank (only show if NOT already in the top 3)
          if (currentUserRank != null && 
              currentUserPoints != null && 
              currentUserId != null &&
              !entries.take(3).any((e) => e.userId == currentUserId)) ...[
            SizedBox(height: AppHeight.s8),
            _buildLeaderboardRow(
              rank: currentUserRank!,
              username: currentUserName ?? "أنت",
              points: currentUserPoints!,
              avatar: null,
              isCurrentUser: true,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLeaderboardRow({
    required int rank,
    required String username,
    required int points,
    String? avatar,
    required bool isCurrentUser,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s8),
      padding: EdgeInsets.all(AppWidth.s12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.s12),
        border: isCurrentUser
            ? Border.all(
                color: ColorManager.primaryLight,
                width: 2,
              )
            : null,
      ),
      child: Row(
        children: [
          // Rank Number
          Container(
            width: AppWidth.s32,
            child: Text(
              "$rank",
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: isCurrentUser ? ColorManager.primaryLight : ColorManager.white,
              ),
            ),
          ),
          SizedBox(width: AppWidth.s12),
          
          // Avatar
          CircleAvatar(
            radius: AppWidth.s20,
            backgroundColor: ColorManager.backgroundDark,
            backgroundImage: avatar != null && avatar.isNotEmpty 
                ? getAvatarImageProvider(_getAvatarUrl(avatar)) 
                : null,
            child: (avatar == null || avatar.isEmpty)
                ? Text(
                    username.isNotEmpty ? username[0].toUpperCase() : '?',
                    style: getBoldStyle(
                      fontSize: FontSize.s14,
                      color: isCurrentUser ? ColorManager.primaryLight : ColorManager.white,
                    ),
                  )
                : null,
          ),
          SizedBox(width: AppWidth.s12),
          
          // Username
          Expanded(
            child: Text(
              username,
              style: getBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          
          // Points
          Text(
            points.toString().replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
              (Match m) => '${m[1]},',
            ),
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: ColorManager.white,
            ),
          ),
        ],
      ),
    );
  }
}
