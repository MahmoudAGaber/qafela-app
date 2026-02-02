// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponse _$BaseResponseFromJson(Map<String, dynamic> json) => BaseResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
    );

Map<String, dynamic> _$BaseResponseToJson(BaseResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
    };

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : UserResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

WalletResponse _$WalletResponseFromJson(Map<String, dynamic> json) =>
    WalletResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : WalletM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WalletResponseToJson(WalletResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

DropItemsResponse _$DropItemsResponseFromJson(Map<String, dynamic> json) =>
    DropItemsResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DropItemM.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DropItemsResponseToJson(DropItemsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

DropItemResponse _$DropItemResponseFromJson(Map<String, dynamic> json) =>
    DropItemResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : DropItemM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DropItemResponseToJson(DropItemResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

LeaderboardResponse _$LeaderboardResponseFromJson(Map<String, dynamic> json) =>
    LeaderboardResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => LeaderboardEntryM.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeaderboardResponseToJson(
        LeaderboardResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

UserRankResponse _$UserRankResponseFromJson(Map<String, dynamic> json) =>
    UserRankResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserRankResponseToJson(UserRankResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

WeeklyLeaderboardResponse _$WeeklyLeaderboardResponseFromJson(
        Map<String, dynamic> json) =>
    WeeklyLeaderboardResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : WeeklyLeaderboardM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WeeklyLeaderboardResponseToJson(
        WeeklyLeaderboardResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

UserWeeklyRankResponse _$UserWeeklyRankResponseFromJson(
        Map<String, dynamic> json) =>
    UserWeeklyRankResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : UserWeeklyRankM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserWeeklyRankResponseToJson(
        UserWeeklyRankResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

SeasonResponse _$SeasonResponseFromJson(Map<String, dynamic> json) =>
    SeasonResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : SeasonM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SeasonResponseToJson(SeasonResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

WithdrawResponse _$WithdrawResponseFromJson(Map<String, dynamic> json) =>
    WithdrawResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : WithdrawResponseM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WithdrawResponseToJson(WithdrawResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

LastWeekWinnerResponse _$LastWeekWinnerResponseFromJson(
        Map<String, dynamic> json) =>
    LastWeekWinnerResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : LastWeekWinnerM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LastWeekWinnerResponseToJson(
        LastWeekWinnerResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

DropSessionResponse _$DropSessionResponseFromJson(Map<String, dynamic> json) =>
    DropSessionResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : DropSessionM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DropSessionResponseToJson(
        DropSessionResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

QafalaResponse _$QafalaResponseFromJson(Map<String, dynamic> json) =>
    QafalaResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : QafalaM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$QafalaResponseToJson(QafalaResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

GameStatsResponse _$GameStatsResponseFromJson(Map<String, dynamic> json) =>
    GameStatsResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : GameStatsM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GameStatsResponseToJson(GameStatsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

TransactionsResponse _$TransactionsResponseFromJson(
        Map<String, dynamic> json) =>
    TransactionsResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TransactionM.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TransactionsResponseToJson(
        TransactionsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

TransactionResponse _$TransactionResponseFromJson(Map<String, dynamic> json) =>
    TransactionResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : TransactionM.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionResponseToJson(
        TransactionResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

AuthTokensResponse _$AuthTokensResponseFromJson(Map<String, dynamic> json) =>
    AuthTokensResponse(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$AuthTokensResponseToJson(AuthTokensResponse instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };

WalletResponseData _$WalletResponseDataFromJson(Map<String, dynamic> json) =>
    WalletResponseData(
      dinar: (json['dinar'] as num?)?.toDouble(),
      usdMinor: (json['usdMinor'] as num?)?.toInt(),
      txCount: (json['txCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WalletResponseDataToJson(WalletResponseData instance) =>
    <String, dynamic>{
      'dinar': instance.dinar,
      'usdMinor': instance.usdMinor,
      'txCount': instance.txCount,
    };

ProfileResponseData _$ProfileResponseDataFromJson(Map<String, dynamic> json) =>
    ProfileResponseData(
      avatarUrl: json['avatarUrl'] as String?,
      bio: json['bio'] as String?,
      bannerColor: json['bannerColor'] as String?,
    );

Map<String, dynamic> _$ProfileResponseDataToJson(
        ProfileResponseData instance) =>
    <String, dynamic>{
      'avatarUrl': instance.avatarUrl,
      'bio': instance.bio,
      'bannerColor': instance.bannerColor,
    };

StatsResponseData _$StatsResponseDataFromJson(Map<String, dynamic> json) =>
    StatsResponseData(
      dropsParticipated: (json['dropsParticipated'] as num?)?.toInt(),
      itemsPurchased: (json['itemsPurchased'] as num?)?.toInt(),
      barterTrades: (json['barterTrades'] as num?)?.toInt(),
      rewardsClaimed: (json['rewardsClaimed'] as num?)?.toInt(),
      badgesEarned: (json['badgesEarned'] as num?)?.toInt(),
      lastLevelUp: json['lastLevelUp'] as String?,
    );

Map<String, dynamic> _$StatsResponseDataToJson(StatsResponseData instance) =>
    <String, dynamic>{
      'dropsParticipated': instance.dropsParticipated,
      'itemsPurchased': instance.itemsPurchased,
      'barterTrades': instance.barterTrades,
      'rewardsClaimed': instance.rewardsClaimed,
      'badgesEarned': instance.badgesEarned,
      'lastLevelUp': instance.lastLevelUp,
    };

UserResponseData _$UserResponseDataFromJson(Map<String, dynamic> json) =>
    UserResponseData(
      id: json['_id'] as String?,
      username: json['username'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      countryCode: json['countryCode'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      points: (json['points'] as num?)?.toInt(),
      wallet: json['wallet'] == null
          ? null
          : WalletResponseData.fromJson(json['wallet'] as Map<String, dynamic>),
      level: (json['level'] as num?)?.toInt(),
      xp: (json['xp'] as num?)?.toInt(),
      xpToNext: (json['xpToNext'] as num?)?.toInt(),
      profile: json['profile'] == null
          ? null
          : ProfileResponseData.fromJson(
              json['profile'] as Map<String, dynamic>),
      stats: json['stats'] == null
          ? null
          : StatsResponseData.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserResponseDataToJson(UserResponseData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'username': instance.username,
      'fullName': instance.fullName,
      'email': instance.email,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'avatarUrl': instance.avatarUrl,
      'points': instance.points,
      'wallet': instance.wallet,
      'level': instance.level,
      'xp': instance.xp,
      'xpToNext': instance.xpToNext,
      'profile': instance.profile,
      'stats': instance.stats,
    };

AuthDataResponse _$AuthDataResponseFromJson(Map<String, dynamic> json) =>
    AuthDataResponse(
      user: json['user'] == null
          ? null
          : UserResponseData.fromJson(json['user'] as Map<String, dynamic>),
      tokens: json['tokens'] == null
          ? null
          : AuthTokensResponse.fromJson(json['tokens'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthDataResponseToJson(AuthDataResponse instance) =>
    <String, dynamic>{
      'user': instance.user,
      'tokens': instance.tokens,
    };

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : AuthDataResponse.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

LevelRewardResponse _$LevelRewardResponseFromJson(Map<String, dynamic> json) =>
    LevelRewardResponse(
      type: json['type'] as String,
      value: json['value'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$LevelRewardResponseToJson(
        LevelRewardResponse instance) =>
    <String, dynamic>{
      'type': instance.type,
      'value': instance.value,
      'name': instance.name,
      'icon': instance.icon,
    };

LevelBadgeResponse _$LevelBadgeResponseFromJson(Map<String, dynamic> json) =>
    LevelBadgeResponse(
      key: json['key'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$LevelBadgeResponseToJson(LevelBadgeResponse instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'icon': instance.icon,
    };

LevelResponseData _$LevelResponseDataFromJson(Map<String, dynamic> json) =>
    LevelResponseData(
      level: (json['level'] as num).toInt(),
      title: json['title'] as String,
      titleEn: json['titleEn'] as String?,
      description: json['description'] as String,
      xpRequired: (json['xpRequired'] as num).toInt(),
      badge: LevelBadgeResponse.fromJson(json['badge'] as Map<String, dynamic>),
      rewards: (json['rewards'] as List<dynamic>)
          .map((e) => LevelRewardResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      unlockFeatures: (json['unlockFeatures'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$LevelResponseDataToJson(LevelResponseData instance) =>
    <String, dynamic>{
      'level': instance.level,
      'title': instance.title,
      'titleEn': instance.titleEn,
      'description': instance.description,
      'xpRequired': instance.xpRequired,
      'badge': instance.badge,
      'rewards': instance.rewards,
      'unlockFeatures': instance.unlockFeatures,
      'isActive': instance.isActive,
    };

LevelsResponse _$LevelsResponseFromJson(Map<String, dynamic> json) =>
    LevelsResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => LevelResponseData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LevelsResponseToJson(LevelsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };

DailyLoginResponseData _$DailyLoginResponseDataFromJson(
        Map<String, dynamic> json) =>
    DailyLoginResponseData(
      streakUpdated: json['streakUpdated'] as bool,
      xpAwarded: (json['xpAwarded'] as num).toInt(),
      currentStreak: (json['currentStreak'] as num).toInt(),
    );

Map<String, dynamic> _$DailyLoginResponseDataToJson(
        DailyLoginResponseData instance) =>
    <String, dynamic>{
      'streakUpdated': instance.streakUpdated,
      'xpAwarded': instance.xpAwarded,
      'currentStreak': instance.currentStreak,
    };

DailyLoginResponse _$DailyLoginResponseFromJson(Map<String, dynamic> json) =>
    DailyLoginResponse(
      message: json['message'] as String,
      status: json['status'] as String,
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : DailyLoginResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DailyLoginResponseToJson(DailyLoginResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'code': instance.code,
      'data': instance.data,
    };
