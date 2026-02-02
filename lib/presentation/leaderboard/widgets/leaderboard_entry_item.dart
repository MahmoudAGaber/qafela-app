import 'package:flutter/material.dart';
import '../../../domain/models/model.dart';
import '../../../app/app_const.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../common/avatar_image.dart';

class LeaderboardEntryItem extends StatelessWidget {
  final LeaderboardEntryM entry;
  final int rank;
  final bool isCurrentUser;
  final String? location; // Optional location field

  const LeaderboardEntryItem({
    super.key,
    required this.entry,
    required this.rank,
    this.isCurrentUser = false,
    this.location,
  });

  Color _getRankBadgeColor(int rank) {
    switch (rank) {
      case 1:
        return ColorManager.primaryLight; // Gold
      case 2:
        return ColorManager.grey; // Silver/Gray
      case 3:
        return ColorManager.warning; // Bronze/Orange
      default:
        return ColorManager.secondaryDark;
    }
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
    final isTopThree = rank <= 3;
    final badgeColor = _getRankBadgeColor(rank);

    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
        border: isCurrentUser
            ? Border.all(
                color: ColorManager.primaryLight,
                width: 2,
              )
            : null,
      ),
      child: Row(
        children: [
          // Medal Icon for Rank 1
          if (rank == 1) ...[
            Container(
              padding: EdgeInsets.all(AppWidth.s8),
              decoration: BoxDecoration(
                color: ColorManager.primaryLight.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.emoji_events_rounded,
                color: ColorManager.primaryLight,
                size: AppSize.s24,
              ),
            ),
            SizedBox(width: AppWidth.s8),
          ],
          
          // Avatar with Rank Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              (entry.avatarUrl ?? entry.avatar) != null
                  ? ClipOval(
                      child: AvatarImage(
                        imagePath: _getAvatarUrl(entry.avatarUrl ?? entry.avatar!),
                        size: AppWidth.s28 * 2,
                        fit: BoxFit.cover,
                        errorWidget: CircleAvatar(
                          radius: AppWidth.s28,
                          backgroundColor: ColorManager.backgroundDark,
                          child: Text(
                            (entry.fullName ?? entry.username).isNotEmpty 
                                ? (entry.fullName ?? entry.username)[0].toUpperCase() 
                                : '?',
                            style: getBoldStyle(
                              fontSize: FontSize.s18,
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: AppWidth.s28,
                      backgroundColor: ColorManager.backgroundDark,
                      child: Text(
                        (entry.fullName ?? entry.username).isNotEmpty 
                            ? (entry.fullName ?? entry.username)[0].toUpperCase() 
                            : '?',
                        style: getBoldStyle(
                          fontSize: FontSize.s18,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
              // Rank Badge Overlay (Bottom Right)
              Positioned(
                right: -AppWidth.s4,
                bottom: -AppWidth.s4,
                child: Container(
                  width: AppWidth.s24,
                  height: AppHeight.s24,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.secondaryDark,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '$rank',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Name and Location
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.fullName ?? entry.username,
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: isCurrentUser ? ColorManager.primaryLight : ColorManager.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (rank == 1 && location != null) ...[
                  SizedBox(height: AppHeight.s4),
                  Text(
                    location!,
                    style: getRegularStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Points (Right Side - End of Row)
          Container(
            width: AppWidth.s80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  entry.points.toString().replaceAllMapped(
                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                    (Match m) => '${m[1]},',
                  ),
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: rank == 1 ? ColorManager.primaryLight : ColorManager.white,
                  ),
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.ltr,
                ),
                Text(
                  'نقطة',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
