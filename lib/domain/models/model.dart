enum ItemRarity {
  common,
  rare,
  epic,
  legendary,
  barter,
  barterResult,
  unknown,
}

extension ItemRarityX on ItemRarity {
  static ItemRarity fromApi(String? value) {
    switch (value?.toLowerCase()) {
      case 'common':
        return ItemRarity.common;
      case 'rare':
        return ItemRarity.rare;
      case 'epic':
        return ItemRarity.epic;
      case 'legendary':
        return ItemRarity.legendary;
      case 'barter':
        return ItemRarity.barter;
      case 'barter_result':
        return ItemRarity.barterResult;
      default:
        return ItemRarity.unknown;
    }
  }

  String get apiValue {
    switch (this) {
      case ItemRarity.common:
        return 'common';
      case ItemRarity.rare:
        return 'rare';
      case ItemRarity.epic:
        return 'epic';
      case ItemRarity.legendary:
        return 'legendary';
      case ItemRarity.barter:
        return 'barter';
      case ItemRarity.barterResult:
        return 'barter_result';
      case ItemRarity.unknown:
        return 'common';
    }
  }

  bool get isRareTier {
    return this == ItemRarity.rare || this == ItemRarity.epic || this == ItemRarity.legendary;
  }

  bool get showsBadge {
    return this != ItemRarity.common && this != ItemRarity.unknown;
  }

  String get localizationKey {
    switch (this) {
      case ItemRarity.common:
        return 'rarity_common';
      case ItemRarity.rare:
        return 'rarity_rare';
      case ItemRarity.epic:
        return 'rarity_epic';
      case ItemRarity.legendary:
        return 'rarity_legendary';
      case ItemRarity.barter:
        return 'rarity_barter';
      case ItemRarity.barterResult:
        return 'rarity_barter_result';
      case ItemRarity.unknown:
        return 'rarity_unknown';
    }
  }
}

// User Model - Plain class, no annotations
class UserM {
  final String id;
  final String username;
  final String fullName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String? avatarUrl;
  final int points;
  final Wallet? wallet;
  final int level;
  final int xp;
  final int xpToNext;
  final Profile? profile;
  final Stats? stats;
  // Additional fields for backward compatibility
  final String? avatar;
  final String? phone;
  final double balance;
  final double totalEarned;
  final int rank;

  const UserM({
    required this.id,
    required this.username,
    required this.fullName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    this.avatarUrl,
    required this.points,
    this.wallet,
    required this.level,
    required this.xp,
    required this.xpToNext,
    this.profile,
    this.stats,
    this.avatar,
    this.phone,
    required this.balance,
    required this.totalEarned,
    required this.rank,
  });

  UserM copyWith({
    String? id,
    String? username,
    String? fullName,
    String? email,
    String? countryCode,
    String? phoneNumber,
    String? avatarUrl,
    int? points,
    Wallet? wallet,
    int? level,
    int? xp,
    int? xpToNext,
    Profile? profile,
    Stats? stats,
    String? avatar,
    String? phone,
    double? balance,
    double? totalEarned,
    int? rank,
  }) {
    return UserM(
      id: id ?? this.id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      countryCode: countryCode ?? this.countryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      points: points ?? this.points,
      wallet: wallet ?? this.wallet,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      xpToNext: xpToNext ?? this.xpToNext,
      profile: profile ?? this.profile,
      stats: stats ?? this.stats,
      avatar: avatar ?? this.avatar,
      phone: phone ?? this.phone,
      balance: balance ?? this.balance,
      totalEarned: totalEarned ?? this.totalEarned,
      rank: rank ?? this.rank,
    );
  }
}

// Wallet Model - Plain class
class Wallet {
  final double dinar;
  final int usdMinor;
  final int txCount;

  const Wallet({
    required this.dinar,
    required this.usdMinor,
    required this.txCount,
  });
}

// Profile Model - Plain class
class Profile {
  final String? avatarUrl;
  final String? bio;
  final String? bannerColor;

  const Profile({
    this.avatarUrl,
    this.bio,
    this.bannerColor,
  });
}

// Stats Model - Plain class
class Stats {
  final int dropsParticipated;
  final int itemsPurchased;
  final int barterTrades;
  final int rewardsClaimed;
  final int badgesEarned;
  final DateTime? lastLevelUp;

  const Stats({
    required this.dropsParticipated,
    required this.itemsPurchased,
    required this.barterTrades,
    required this.rewardsClaimed,
    required this.badgesEarned,
    this.lastLevelUp,
  });
}

// Drop Item Model - Plain class
class DropItemM {
  final String id;
  final String name;
  final int price;
  final int stock;
  final int maxStock;
  final String icon;
  final String type;
  final ItemRarity rarity;
  final int? pointsValue;
  final bool isRare;
  final String? imageUrl;

  const DropItemM({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.maxStock,
    required this.icon,
    required this.type,
    this.rarity = ItemRarity.common,
    this.pointsValue,
    this.isRare = false,
    this.imageUrl,
  });

  DropItemM copyWith({
    String? id,
    String? name,
    int? price,
    int? stock,
    int? maxStock,
    String? icon,
    String? type,
    ItemRarity? rarity,
    int? pointsValue,
    bool? isRare,
    String? imageUrl,
  }) {
    return DropItemM(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      maxStock: maxStock ?? this.maxStock,
      icon: icon ?? this.icon,
      type: type ?? this.type,
      rarity: rarity ?? this.rarity,
      pointsValue: pointsValue ?? this.pointsValue,
      isRare: isRare ?? this.isRare,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  factory DropItemM.fromJson(Map<String, dynamic> json) {
    final rawRarity = json['rarity'] ?? json['type'];
    var rarity = ItemRarityX.fromApi(rawRarity is String ? rawRarity : null);
    if (rarity == ItemRarity.unknown) {
      rarity = json['isRare'] == true ? ItemRarity.rare : ItemRarity.common;
    }

    return DropItemM(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: json['price'] ?? 0,
      stock: json['stock'] ?? 0,
      maxStock: json['maxStock'] ?? 0,
      icon: json['icon'] ?? '',
      type: json['type'] ?? '',
      rarity: rarity,
      pointsValue: json['pointsValue'],
      isRare: json['isRare'] ?? rarity.isRareTier,
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'maxStock': maxStock,
      'icon': icon,
      'type': type,
      'rarity': rarity.apiValue,
      'pointsValue': pointsValue,
      'isRare': isRare,
      'imageUrl': imageUrl,
    };
  }
}

// Leaderboard Entry Model - Plain class
class LeaderboardEntryM {
  final int rank;
  final String userId;
  final String username;
  final String? fullName;
  final String? avatarUrl;
  final int points;
  final String? avatar; // Legacy field

  const LeaderboardEntryM({
    required this.rank,
    required this.userId,
    required this.username,
    this.fullName,
    this.avatarUrl,
    required this.points,
    this.avatar, // Legacy
  });

  factory LeaderboardEntryM.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntryM(
      rank: json['rank'] ?? 0,
      userId: json['userId'] ?? json['_id'] ?? '',
      username: json['username'] ?? '',
      fullName: json['fullName'],
      avatarUrl: json['avatarUrl'],
      points: json['points'] ?? 0,
      avatar: json['avatar'] ?? json['avatarUrl'], // Support both fields
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rank': rank,
      'userId': userId,
      'username': username,
      'fullName': fullName,
      'avatarUrl': avatarUrl,
      'points': points,
      'avatar': avatar ?? avatarUrl,
    };
  }
}

// Season Model - Plain class
class SeasonM {
  final String id;
  final DateTime startAt;
  final DateTime endAt;
  final bool finalized;

  const SeasonM({
    required this.id,
    required this.startAt,
    required this.endAt,
    required this.finalized,
  });

  factory SeasonM.fromJson(Map<String, dynamic> json) {
    return SeasonM(
      id: json['id'] ?? '',
      startAt: json['startAt'] is String 
          ? DateTime.parse(json['startAt'])
          : (json['startAt'] as DateTime),
      endAt: json['endAt'] is String 
          ? DateTime.parse(json['endAt'])
          : (json['endAt'] as DateTime),
      finalized: json['finalized'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'startAt': startAt.toIso8601String(),
      'endAt': endAt.toIso8601String(),
      'finalized': finalized,
    };
  }
}

// Weekly Leaderboard Model - Plain class
class WeeklyLeaderboardM {
  final SeasonM season;
  final List<LeaderboardEntryM> top;
  final int numberOfWinners;

  const WeeklyLeaderboardM({
    required this.season,
    required this.top,
    required this.numberOfWinners,
  });

  factory WeeklyLeaderboardM.fromJson(Map<String, dynamic> json) {
    return WeeklyLeaderboardM(
      season: SeasonM.fromJson(json['season'] ?? {}),
      top: (json['top'] as List<dynamic>?)
              ?.map((e) => LeaderboardEntryM.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      numberOfWinners: json['numberOfWinners'] ?? 10,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'season': season.toJson(),
      'top': top.map((e) => e.toJson()).toList(),
      'numberOfWinners': numberOfWinners,
    };
  }
}

// User Weekly Rank Model - Plain class
class UserWeeklyRankM {
  final String username;
  final int points;
  final int rank;

  const UserWeeklyRankM({
    required this.username,
    required this.points,
    required this.rank,
  });

  factory UserWeeklyRankM.fromJson(Map<String, dynamic> json) {
    return UserWeeklyRankM(
      username: json['username'] ?? '',
      points: json['points'] ?? 0,
      rank: json['rank'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'points': points,
      'rank': rank,
    };
  }
}

// Withdraw Response Model - Plain class
class WithdrawResponseM {
  final int dinarAmount;
  final int newWeeklyPoints;
  final double newDinarBalance;

  const WithdrawResponseM({
    required this.dinarAmount,
    required this.newWeeklyPoints,
    required this.newDinarBalance,
  });

  factory WithdrawResponseM.fromJson(Map<String, dynamic> json) {
    return WithdrawResponseM(
      dinarAmount: json['dinarAmount'] ?? 0,
      newWeeklyPoints: json['newWeeklyPoints'] ?? 0,
      newDinarBalance: (json['newDinarBalance'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dinarAmount': dinarAmount,
      'newWeeklyPoints': newWeeklyPoints,
      'newDinarBalance': newDinarBalance,
    };
  }
}

// Last Week Winner Model - Plain class
class LastWeekWinnerM {
  final String? username;
  final String? fullName;
  final String? avatarUrl;
  final int points;
  final int rank;
  final SeasonM? season;

  const LastWeekWinnerM({
    this.username,
    this.fullName,
    this.avatarUrl,
    required this.points,
    required this.rank,
    this.season,
  });

  factory LastWeekWinnerM.fromJson(Map<String, dynamic> json) {
    return LastWeekWinnerM(
      username: json['username'],
      fullName: json['fullName'],
      avatarUrl: json['avatarUrl'],
      points: json['points'] ?? 0,
      rank: json['rank'] ?? 0,
      season: json['season'] != null ? SeasonM.fromJson(json['season']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'fullName': fullName,
      'avatarUrl': avatarUrl,
      'points': points,
      'rank': rank,
      'season': season?.toJson(),
    };
  }
}

// Transaction Model - Plain class
class TransactionM {
  final String id;
  final String type;
  final double amount;
  final String item;
  final DateTime date;
  final String? method;

  const TransactionM({
    required this.id,
    required this.type,
    required this.amount,
    required this.item,
    required this.date,
    this.method,
  });

  factory TransactionM.fromJson(Map<String, dynamic> json) {
    return TransactionM(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      item: json['item'] ?? '',
      date: _parseDate(json['date']),
      method: json['method'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'item': item,
      'date': date.toIso8601String(),
      'method': method,
    };
  }
}

// Wallet Model - Plain class
class WalletM {
  final double balance;
  final double points;
  final double totalEarned;
  final List<TransactionM> transactions;

  const WalletM({
    required this.balance,
    required this.points,
    required this.totalEarned,
    required this.transactions,
  });

  factory WalletM.fromJson(Map<String, dynamic> json) {
    return WalletM(
      balance: (json['balance'] ?? 0).toDouble(),
      points: (json['points'] ?? 0).toDouble(),
      totalEarned: (json['totalEarned'] ?? 0).toDouble(),
      transactions: (json['transactions'] as List<dynamic>?)
              ?.map((e) => TransactionM.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'balance': balance,
      'points': points,
      'totalEarned': totalEarned,
      'transactions': transactions.map((e) => e.toJson()).toList(),
    };
  }
}

// Game Stats Model - Plain class
class GameStatsM {
  final int totalDrops;
  final int successfulDrops;
  final int totalPoints;
  final int currentRank;
  final DateTime lastDropTime;

  const GameStatsM({
    required this.totalDrops,
    required this.successfulDrops,
    required this.totalPoints,
    required this.currentRank,
    required this.lastDropTime,
  });

  factory GameStatsM.fromJson(Map<String, dynamic> json) {
    return GameStatsM(
      totalDrops: json['totalDrops'] ?? 0,
      successfulDrops: json['successfulDrops'] ?? 0,
      totalPoints: json['totalPoints'] ?? 0,
      currentRank: json['currentRank'] ?? 0,
      lastDropTime: _parseDate(json['lastDropTime']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalDrops': totalDrops,
      'successfulDrops': successfulDrops,
      'totalPoints': totalPoints,
      'currentRank': currentRank,
      'lastDropTime': lastDropTime.toIso8601String(),
    };
  }
}

// Drop Session Model - Plain class
class DropSessionM {
  final String id;
  final bool isActive;
  final DateTime startTime;
  final DateTime endTime;
  final List<DropItemM> availableItems;
  final int currentStock;

  const DropSessionM({
    required this.id,
    required this.isActive,
    required this.startTime,
    required this.endTime,
    required this.availableItems,
    required this.currentStock,
  });

  factory DropSessionM.fromJson(Map<String, dynamic> json) {
    return DropSessionM(
      id: json['id'] ?? '',
      isActive: json['isActive'] ?? false,
      startTime: _parseDate(json['startTime']),
      endTime: _parseDate(json['endTime']),
      availableItems: (json['availableItems'] as List<dynamic>?)
              ?.map((e) => DropItemM.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      currentStock: json['currentStock'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isActive': isActive,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'availableItems': availableItems.map((e) => e.toJson()).toList(),
      'currentStock': currentStock,
    };
  }
}

DateTime _parseDate(dynamic value) {
  if (value is String && value.isNotEmpty) {
    return DateTime.parse(value);
  }
  if (value is int) {
    return DateTime.fromMillisecondsSinceEpoch(value);
  }
  return DateTime.now();
}

// Qafala Template Model - Plain class
class QafalaTemplateM {
  final String? imageUrl;
  final String? name;

  const QafalaTemplateM({
    this.imageUrl,
    this.name,
  });

  factory QafalaTemplateM.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const QafalaTemplateM();
    }
    return QafalaTemplateM(
      imageUrl: json['imageUrl'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imageUrl': imageUrl,
      'name': name,
    };
  }
}

// Qafala Model - Plain class
class QafalaM {
  final String id;
  final String slotKey;
  final DateTime startAt;
  final DateTime endAt;
  final DropSessionM? drop;
  final QafalaTemplateM? template;
  final bool isActive;
  final int timeRemaining; // milliseconds
  final int timeUntilStart; // milliseconds

  const QafalaM({
    required this.id,
    required this.slotKey,
    required this.startAt,
    required this.endAt,
    this.drop,
    this.template,
    required this.isActive,
    required this.timeRemaining,
    required this.timeUntilStart,
  });

  factory QafalaM.fromJson(Map<String, dynamic> json) {
    // Map drop object to DropSessionM format
    DropSessionM? dropSession;
    if (json['drop'] != null) {
      final dropData = json['drop'] as Map<String, dynamic>;
      // Transform drop format (startsAt/endsAt/items) to DropSessionM format (startTime/endTime/availableItems)
      final items = dropData['items'] as List<dynamic>?;
      final availableItems = items?.map((item) {
        final itemMap = item as Map<String, dynamic>;
        return DropItemM.fromJson({
          'id': itemMap['_id'] ?? itemMap['key'] ?? '',
          'name': itemMap['title'] ?? '',
          'price': itemMap['priceDinar'] ?? 0,
          'stock': itemMap['stock'] ?? 0,
          'maxStock': itemMap['initialStock'] ?? itemMap['stock'] ?? 0,
          'icon': itemMap['visualId'] ?? itemMap['key'] ?? '',
          'type': itemMap['type'] ?? '',
          'rarity': itemMap['rarity'] ?? 'common',
          'pointsValue': itemMap['givesPoints'],
          'isRare': (itemMap['rarity'] ?? 'common') != 'common',
          'imageUrl': itemMap['imageUrl'],
        });
      }).toList() ?? [];
      
      final startTime = dropData['startsAt'] != null
          ? (dropData['startsAt'] is String
              ? DateTime.parse(dropData['startsAt'] as String)
              : DateTime.fromMillisecondsSinceEpoch(dropData['startsAt'] as int))
          : DateTime.now();
      final endTime = dropData['endsAt'] != null
          ? (dropData['endsAt'] is String
              ? DateTime.parse(dropData['endsAt'] as String)
              : DateTime.fromMillisecondsSinceEpoch(dropData['endsAt'] as int))
          : DateTime.now();
      
      dropSession = DropSessionM(
        id: dropData['_id'] ?? dropData['id'] ?? '',
        isActive: dropData['isActive'] ?? false,
        startTime: startTime,
        endTime: endTime,
        availableItems: availableItems,
        currentStock: availableItems.fold<int>(0, (sum, item) => sum + item.stock),
      );
    }
    
    return QafalaM(
      id: json['_id'] ?? json['id'] ?? '',
      slotKey: json['slotKey'] ?? '',
      startAt: json['startAt'] != null
          ? (json['startAt'] is String
              ? DateTime.parse(json['startAt'] as String)
              : DateTime.fromMillisecondsSinceEpoch(json['startAt'] as int))
          : DateTime.now(),
      endAt: json['endAt'] != null
          ? (json['endAt'] is String
              ? DateTime.parse(json['endAt'] as String)
              : DateTime.fromMillisecondsSinceEpoch(json['endAt'] as int))
          : DateTime.now(),
      drop: dropSession,
      template: json['template'] != null
          ? QafalaTemplateM.fromJson(json['template'] as Map<String, dynamic>)
          : null,
      isActive: json['isActive'] ?? false,
      timeRemaining: json['timeRemaining'] ?? 0,
      timeUntilStart: json['timeUntilStart'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slotKey': slotKey,
      'startAt': startAt.toIso8601String(),
      'endAt': endAt.toIso8601String(),
      'drop': drop?.toJson(),
      'template': template?.toJson(),
      'isActive': isActive,
      'timeRemaining': timeRemaining,
      'timeUntilStart': timeUntilStart,
    };
  }
}

// Level Reward Model - Plain class
class LevelRewardM {
  final String type; // "badge" | "item" | "dinar" | "points"
  final String value;
  final String name;
  final String? icon;

  const LevelRewardM({
    required this.type,
    required this.value,
    required this.name,
    this.icon,
  });

  factory LevelRewardM.fromJson(Map<String, dynamic> json) {
    return LevelRewardM(
      type: json['type'] ?? '',
      value: json['value'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'value': value,
      'name': name,
      'icon': icon,
    };
  }
}

// Level Badge Model - Plain class
class LevelBadgeM {
  final String key;
  final String name;
  final String icon;

  const LevelBadgeM({
    required this.key,
    required this.name,
    required this.icon,
  });

  factory LevelBadgeM.fromJson(Map<String, dynamic> json) {
    return LevelBadgeM(
      key: json['key'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'name': name,
      'icon': icon,
    };
  }
}

// Level Model - Plain class (XP-based)
class LevelM {
  final int level;
  final String title;
  final String? titleEn;
  final String description;
  final int xpRequired; // Total XP needed to reach this level
  final LevelBadgeM badge;
  final List<LevelRewardM> rewards;
  final List<String>? unlockFeatures;
  final bool isActive;
  // UI state flags (not from backend)
  final bool isLocked;
  final bool isCurrent;
  final bool isCompleted;

  const LevelM({
    required this.level,
    required this.title,
    this.titleEn,
    required this.description,
    required this.xpRequired,
    required this.badge,
    required this.rewards,
    this.unlockFeatures,
    required this.isActive,
    this.isLocked = false,
    this.isCurrent = false,
    this.isCompleted = false,
  });

  factory LevelM.fromJson(Map<String, dynamic> json) {
    return LevelM(
      level: json['level'] ?? 0,
      title: json['title'] ?? '',
      titleEn: json['titleEn'],
      description: json['description'] ?? '',
      xpRequired: json['xpRequired'] ?? 0,
      badge: LevelBadgeM.fromJson(json['badge'] ?? {}),
      rewards: (json['rewards'] as List<dynamic>?)
          ?.map((r) => LevelRewardM.fromJson(r as Map<String, dynamic>))
          .toList() ?? [],
      unlockFeatures: (json['unlockFeatures'] as List<dynamic>?)
          ?.map((f) => f.toString())
          .toList(),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'title': title,
      'titleEn': titleEn,
      'description': description,
      'xpRequired': xpRequired,
      'badge': badge.toJson(),
      'rewards': rewards.map((r) => r.toJson()).toList(),
      'unlockFeatures': unlockFeatures,
      'isActive': isActive,
    };
  }

  LevelM copyWith({
    int? level,
    String? title,
    String? titleEn,
    String? description,
    int? xpRequired,
    LevelBadgeM? badge,
    List<LevelRewardM>? rewards,
    List<String>? unlockFeatures,
    bool? isActive,
    bool? isLocked,
    bool? isCurrent,
    bool? isCompleted,
  }) {
    return LevelM(
      level: level ?? this.level,
      title: title ?? this.title,
      titleEn: titleEn ?? this.titleEn,
      description: description ?? this.description,
      xpRequired: xpRequired ?? this.xpRequired,
      badge: badge ?? this.badge,
      rewards: rewards ?? this.rewards,
      unlockFeatures: unlockFeatures ?? this.unlockFeatures,
      isActive: isActive ?? this.isActive,
      isLocked: isLocked ?? this.isLocked,
      isCurrent: isCurrent ?? this.isCurrent,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// Achievement Model - Plain class
class AchievementM {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int pointsReward;
  final DateTime completedDate;
  final bool isNew;

  const AchievementM({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.pointsReward,
    required this.completedDate,
    this.isNew = false,
  });
}

// Challenge Model - Plain class
class ChallengeM {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int currentProgress;
  final int targetProgress;
  final int pointsReward;
  final bool isLocked;
  final bool rewardLocked;

  const ChallengeM({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.currentProgress,
    required this.targetProgress,
    required this.pointsReward,
    this.isLocked = false,
    this.rewardLocked = false,
  });
}

// Activity Model - Plain class
class ActivityM {
  final String id;
  final String type; // 'purchase', 'caravan', 'trade', 'reward', 'item'
  final String title;
  final String subtitle;
  final DateTime timestamp;
  final String? pointsChange; // '+200', '-50', '+10', '--', null
  final String? icon; // Icon identifier
  final String? color; // Icon color identifier
  final String? imageUrl;

  const ActivityM({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    this.pointsChange,
    this.icon,
    this.color,
    this.imageUrl,
  });
}

class DropPurchaseM {
  final int stockLeft;
  final int? points;

  const DropPurchaseM({
    required this.stockLeft,
    this.points,
  });
}

class InventoryItemM {
  final String? itemId;
  final String? typeKey;
  final String title;
  final String? icon;
  final String? rarity;
  final int points;
  final int qty;
  final String kind;

  const InventoryItemM({
    this.itemId,
    this.typeKey,
    required this.title,
    this.icon,
    this.rarity,
    required this.points,
    required this.qty,
    required this.kind,
  });
}

class BarterItemMetaM {
  final String key;
  final String name;
  final String? icon;
  final String? rarity;
  final int points;

  const BarterItemMetaM({
    required this.key,
    required this.name,
    this.icon,
    this.rarity,
    required this.points,
  });
}

class BarterHistoryEntryM {
  final String id;
  final DateTime createdAt;
  final bool used;
  final List<BarterItemMetaM> inputs;
  final BarterItemMetaM result;

  const BarterHistoryEntryM({
    required this.id,
    required this.createdAt,
    required this.used,
    required this.inputs,
    required this.result,
  });
}

class BarterRecipeM {
  final List<BarterItemMetaM> inputs;
  final BarterItemMetaM result;

  const BarterRecipeM({
    required this.inputs,
    required this.result,
  });
}

class DropHistoryEntryM {
  final String id;
  final String name;
  final DateTime startsAt;
  final DateTime endsAt;
  final String status;
  final bool participated;
  final int totalItems;
  final int totalSpent;
  final String slot;

  const DropHistoryEntryM({
    required this.id,
    required this.name,
    required this.startsAt,
    required this.endsAt,
    required this.status,
    required this.participated,
    required this.totalItems,
    required this.totalSpent,
    required this.slot,
  });
}

class DropPurchaseEntryM {
  final String id;
  final String itemId;
  final int qty;
  final int costDinar;
  final int pointsGained;
  final DateTime createdAt;
  final DropPurchaseItemMetaM? item;

  const DropPurchaseEntryM({
    required this.id,
    required this.itemId,
    required this.qty,
    required this.costDinar,
    required this.pointsGained,
    required this.createdAt,
    this.item,
  });
}

class DropPurchaseItemMetaM {
  final String title;
  final String? rarity;
  final String? visualId;
  final String? imageUrl;
  final bool barter;
  final int givesPoints;

  const DropPurchaseItemMetaM({
    required this.title,
    this.rarity,
    this.visualId,
    this.imageUrl,
    required this.barter,
    required this.givesPoints,
  });
}

// Caravan Item Model - Plain class
class CaravanItemM {
  final String id;
  final String name;
  final int points;
  final int stock;
  final int maxStock;
  final String icon; // Icon identifier

  const CaravanItemM({
    required this.id,
    required this.name,
    required this.points,
    required this.stock,
    required this.maxStock,
    required this.icon,
  });
}

// Caravan Model - Plain class
class CaravanM {
  final String id;
  final String name;
  final DateTime dateTime;
  final String status; // 'active', 'finished', 'upcoming'
  final String icon; // Icon identifier
  final List<CaravanItemM> items;
  final int totalParticipants;
  final bool userJoined;
  final List<String>? userPurchases; // Item IDs purchased by user

  const CaravanM({
    required this.id,
    required this.name,
    required this.dateTime,
    required this.status,
    required this.icon,
    required this.items,
    required this.totalParticipants,
    this.userJoined = false,
    this.userPurchases,
  });
}
