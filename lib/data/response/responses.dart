import 'package:json_annotation/json_annotation.dart';
import '../../domain/models/model.dart';

part 'responses.g.dart';

@JsonSerializable()
class BaseResponse {
  final String message;
  final String status; // "success" | "error" | "failure"
  final int code; // HTTP status code
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get error => status != 'success';

  const BaseResponse({
    required this.message,
    required this.status,
    required this.code,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json) => _$BaseResponseFromJson(json);
  Map<String, dynamic> toJson() => _$BaseResponseToJson(this);
}

@JsonSerializable()
class UserResponse extends BaseResponse {
  final UserResponseData? data;

  const UserResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) => _$UserResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UserResponseToJson(this);
}

@JsonSerializable()
class WalletResponse extends BaseResponse {
  final WalletM? data;

  const WalletResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory WalletResponse.fromJson(Map<String, dynamic> json) => _$WalletResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WalletResponseToJson(this);
}

@JsonSerializable()
class DropItemsResponse extends BaseResponse {
  final List<DropItemM>? data;

  const DropItemsResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory DropItemsResponse.fromJson(Map<String, dynamic> json) => _$DropItemsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DropItemsResponseToJson(this);
}

@JsonSerializable()
class DropItemResponse extends BaseResponse {
  final DropItemM? data;

  const DropItemResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory DropItemResponse.fromJson(Map<String, dynamic> json) => _$DropItemResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DropItemResponseToJson(this);
}

@JsonSerializable()
class LeaderboardResponse extends BaseResponse {
  final List<LeaderboardEntryM>? data;

  const LeaderboardResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory LeaderboardResponse.fromJson(Map<String, dynamic> json) => _$LeaderboardResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LeaderboardResponseToJson(this);
}

@JsonSerializable()
class UserRankResponse extends BaseResponse {
  final int? data;

  const UserRankResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory UserRankResponse.fromJson(Map<String, dynamic> json) => _$UserRankResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UserRankResponseToJson(this);
}

@JsonSerializable()
class WeeklyLeaderboardResponse extends BaseResponse {
  final WeeklyLeaderboardM? data;

  const WeeklyLeaderboardResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory WeeklyLeaderboardResponse.fromJson(Map<String, dynamic> json) => _$WeeklyLeaderboardResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WeeklyLeaderboardResponseToJson(this);
}

@JsonSerializable()
class UserWeeklyRankResponse extends BaseResponse {
  final UserWeeklyRankM? data;

  const UserWeeklyRankResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory UserWeeklyRankResponse.fromJson(Map<String, dynamic> json) => _$UserWeeklyRankResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UserWeeklyRankResponseToJson(this);
}

@JsonSerializable()
class SeasonResponse extends BaseResponse {
  final SeasonM? data;

  const SeasonResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory SeasonResponse.fromJson(Map<String, dynamic> json) => _$SeasonResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SeasonResponseToJson(this);
}

@JsonSerializable()
class WithdrawResponse extends BaseResponse {
  final WithdrawResponseM? data;

  const WithdrawResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory WithdrawResponse.fromJson(Map<String, dynamic> json) => _$WithdrawResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WithdrawResponseToJson(this);
}

@JsonSerializable()
class LastWeekWinnerResponse extends BaseResponse {
  final LastWeekWinnerM? data;

  const LastWeekWinnerResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory LastWeekWinnerResponse.fromJson(Map<String, dynamic> json) => _$LastWeekWinnerResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LastWeekWinnerResponseToJson(this);
}

@JsonSerializable()
class DropSessionResponse extends BaseResponse {
  final DropSessionM? data;

  const DropSessionResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory DropSessionResponse.fromJson(Map<String, dynamic> json) => _$DropSessionResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DropSessionResponseToJson(this);
}

@JsonSerializable()
class QafalaResponse extends BaseResponse {
  final QafalaM? data;

  const QafalaResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory QafalaResponse.fromJson(Map<String, dynamic> json) => _$QafalaResponseFromJson(json);
  Map<String, dynamic> toJson() => _$QafalaResponseToJson(this);
}

@JsonSerializable()
class GameStatsResponse extends BaseResponse {
  final GameStatsM? data;

  const GameStatsResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory GameStatsResponse.fromJson(Map<String, dynamic> json) => _$GameStatsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GameStatsResponseToJson(this);
}

@JsonSerializable()
class TransactionsResponse extends BaseResponse {
  final List<TransactionM>? data;

  const TransactionsResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory TransactionsResponse.fromJson(Map<String, dynamic> json) => _$TransactionsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionsResponseToJson(this);
}

@JsonSerializable()
class TransactionResponse extends BaseResponse {
  final TransactionM? data;

  const TransactionResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory TransactionResponse.fromJson(Map<String, dynamic> json) => _$TransactionResponseFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionResponseToJson(this);
}

@JsonSerializable()
class AuthTokensResponse {
  final String access;
  final String refresh;

  const AuthTokensResponse({
    required this.access,
    required this.refresh,
  });

  factory AuthTokensResponse.fromJson(Map<String, dynamic> json) => _$AuthTokensResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthTokensResponseToJson(this);
}

@JsonSerializable()
class WalletResponseData {
  final double? dinar;
  final int? usdMinor;
  final int? txCount;

  const WalletResponseData({
    this.dinar,
    this.usdMinor,
    this.txCount,
  });

  factory WalletResponseData.fromJson(Map<String, dynamic> json) => _$WalletResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$WalletResponseDataToJson(this);
}

@JsonSerializable()
class ProfileResponseData {
  final String? avatarUrl;
  final String? bio;
  final String? bannerColor;

  const ProfileResponseData({
    this.avatarUrl,
    this.bio,
    this.bannerColor,
  });

  factory ProfileResponseData.fromJson(Map<String, dynamic> json) => _$ProfileResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileResponseDataToJson(this);
}

@JsonSerializable()
class StatsResponseData {
  final int? dropsParticipated;
  final int? itemsPurchased;
  final int? barterTrades;
  final int? rewardsClaimed;
  final int? badgesEarned;
  final String? lastLevelUp;

  const StatsResponseData({
    this.dropsParticipated,
    this.itemsPurchased,
    this.barterTrades,
    this.rewardsClaimed,
    this.badgesEarned,
    this.lastLevelUp,
  });

  factory StatsResponseData.fromJson(Map<String, dynamic> json) => _$StatsResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$StatsResponseDataToJson(this);
}

@JsonSerializable()
class UserResponseData {
  @JsonKey(name: '_id')
  final String? id;
  final String? username;
  final String? fullName;
  final String? email;
  final String? countryCode;
  final String? phoneNumber;
  final String? avatarUrl;
  final int? points;
  final WalletResponseData? wallet;
  final int? level;
  final int? xp;
  final int? xpToNext;
  final ProfileResponseData? profile;
  final StatsResponseData? stats;

  const UserResponseData({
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

  factory UserResponseData.fromJson(Map<String, dynamic> json) => _$UserResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$UserResponseDataToJson(this);
}

@JsonSerializable()
class AuthDataResponse {
  final UserResponseData? user;
  final AuthTokensResponse? tokens;

  const AuthDataResponse({
    this.user,
    this.tokens,
  });

  factory AuthDataResponse.fromJson(Map<String, dynamic> json) => _$AuthDataResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthDataResponseToJson(this);
}

@JsonSerializable()
class AuthResponse extends BaseResponse {
  final AuthDataResponse? data;

  const AuthResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}

// Level Reward Response
@JsonSerializable()
class LevelRewardResponse {
  final String type; // "badge" | "item" | "dinar" | "points"
  final String value;
  final String name;
  final String? icon;

  const LevelRewardResponse({
    required this.type,
    required this.value,
    required this.name,
    this.icon,
  });

  factory LevelRewardResponse.fromJson(Map<String, dynamic> json) => _$LevelRewardResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LevelRewardResponseToJson(this);
}

// Level Badge Response
@JsonSerializable()
class LevelBadgeResponse {
  final String key;
  final String name;
  final String icon;

  const LevelBadgeResponse({
    required this.key,
    required this.name,
    required this.icon,
  });

  factory LevelBadgeResponse.fromJson(Map<String, dynamic> json) => _$LevelBadgeResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LevelBadgeResponseToJson(this);
}

// Level Response Data
@JsonSerializable()
class LevelResponseData {
  final int level;
  final String title;
  final String? titleEn;
  final String description;
  final int xpRequired;
  final LevelBadgeResponse badge;
  final List<LevelRewardResponse> rewards;
  final List<String>? unlockFeatures;
  final bool isActive;

  const LevelResponseData({
    required this.level,
    required this.title,
    this.titleEn,
    required this.description,
    required this.xpRequired,
    required this.badge,
    required this.rewards,
    this.unlockFeatures,
    required this.isActive,
  });

  factory LevelResponseData.fromJson(Map<String, dynamic> json) => _$LevelResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$LevelResponseDataToJson(this);
}

// Levels Response
@JsonSerializable()
class LevelsResponse extends BaseResponse {
  final List<LevelResponseData>? data;

  const LevelsResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory LevelsResponse.fromJson(Map<String, dynamic> json) => _$LevelsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LevelsResponseToJson(this);
}

// Daily Login Response Data
@JsonSerializable()
class DailyLoginResponseData {
  final bool streakUpdated;
  final int xpAwarded;
  final int currentStreak;

  const DailyLoginResponseData({
    required this.streakUpdated,
    required this.xpAwarded,
    required this.currentStreak,
  });

  factory DailyLoginResponseData.fromJson(Map<String, dynamic> json) => _$DailyLoginResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$DailyLoginResponseDataToJson(this);
}

// Daily Login Response
@JsonSerializable()
class DailyLoginResponse extends BaseResponse {
  final DailyLoginResponseData? data;

  const DailyLoginResponse({
    required super.message,
    required super.status,
    required super.code,
    this.data,
  });

  factory DailyLoginResponse.fromJson(Map<String, dynamic> json) => _$DailyLoginResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DailyLoginResponseToJson(this);
}
