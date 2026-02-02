// Plain model for mapper - no annotations
class UserResponseDto {
  final String? id;
  final String? username;
  final String? fullName;
  final String? email;
  final String? countryCode;
  final String? phoneNumber;
  final String? avatarUrl;
  final int? points;
  final WalletDto? wallet;
  final int? level;
  final int? xp;
  final int? xpToNext;
  final ProfileDto? profile;
  final StatsDto? stats;

  const UserResponseDto({
    this.id,
    this.username,
    this.fullName,
    this.email,
    this.countryCode,
    this.phoneNumber,
    this.avatarUrl,
    this.points,
    this.wallet,
    this.level,
    this.xp,
    this.xpToNext,
    this.profile,
    this.stats,
  });
}

class WalletDto {
  final double? dinar;
  final int? usdMinor;
  final int? txCount;

  const WalletDto({
    this.dinar,
    this.usdMinor,
    this.txCount,
  });
}

class ProfileDto {
  final String? avatarUrl;
  final String? bio;
  final String? bannerColor;

  const ProfileDto({
    this.avatarUrl,
    this.bio,
    this.bannerColor,
  });
}

class StatsDto {
  final int? dropsParticipated;
  final int? itemsPurchased;
  final int? barterTrades;
  final int? rewardsClaimed;
  final int? badgesEarned;
  final DateTime? lastLevelUp;

  const StatsDto({
    this.dropsParticipated,
    this.itemsPurchased,
    this.barterTrades,
    this.rewardsClaimed,
    this.badgesEarned,
    this.lastLevelUp,
  });
}

class AuthTokensDto {
  final String access;
  final String refresh;

  const AuthTokensDto({
    required this.access,
    required this.refresh,
  });
}

class AuthDataDto {
  final UserResponseDto? user;
  final AuthTokensDto? tokens;

  const AuthDataDto({
    this.user,
    this.tokens,
  });
}



