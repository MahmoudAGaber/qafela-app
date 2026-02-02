import '../../app/extenstion.dart';
import '../../domain/models/model.dart';
import '../network/requests.dart';
import '../response/responses.dart';

// Extension Mappers
extension UserMapper on UserResponseData? {
  UserM toDomain() {
    final walletDinar = this?.wallet?.dinar;
    return UserM(
      id: this?.id.orEmpty() ?? '0',
      username: this?.username.orEmpty() ?? '',
      fullName: this?.fullName.orEmpty() ?? '',
      email: this?.email.orEmpty() ?? '',
      countryCode: this?.countryCode.orEmpty() ?? '',
      phoneNumber: this?.phoneNumber.orEmpty() ?? '',
      avatarUrl: this?.avatarUrl ?? this?.profile?.avatarUrl,
      points: this?.points.orZero() ?? 0,
      wallet: this?.wallet != null
          ? Wallet(
              dinar: this!.wallet!.dinar ?? 0.0,
              usdMinor: this!.wallet!.usdMinor ?? 0,
              txCount: this!.wallet!.txCount ?? 0,
            )
          : null,
      level: this?.level.orZero() ?? 0,
      xp: this?.xp.orZero() ?? 0,
      xpToNext: this?.xpToNext.orZero() ?? 0,
      profile: this?.profile != null
          ? Profile(
              avatarUrl: this!.profile!.avatarUrl,
              bio: this!.profile!.bio,
              bannerColor: this!.profile!.bannerColor,
            )
          : null,
      stats: this?.stats != null
          ? Stats(
              dropsParticipated: this!.stats!.dropsParticipated ?? 0,
              itemsPurchased: this!.stats!.itemsPurchased ?? 0,
              barterTrades: this!.stats!.barterTrades ?? 0,
              rewardsClaimed: this!.stats!.rewardsClaimed ?? 0,
              badgesEarned: this!.stats!.badgesEarned ?? 0,
              lastLevelUp: this!.stats!.lastLevelUp != null
                  ? DateTime.tryParse(this!.stats!.lastLevelUp!)
                  : null,
            )
          : null,
      // Backward compatibility fields
      avatar: this?.avatarUrl ?? this?.profile?.avatarUrl,
      phone: this?.phoneNumber,
      balance: walletDinar.orDZero(),
      totalEarned: 0.0,
      rank: 0,
    );
  }
}

extension AuthMapper on AuthResponse? {
  UserM toDomain() {
    if (this?.data?.user == null) {
      throw Exception('User data is null in auth response');
    }
    return this!.data!.user!.toDomain();
  }
}

extension UserResponseMapper on UserResponse? {
  UserM toDomain() {
    if (this?.data == null) {
      throw Exception('User data is null in user response');
    }
    return this!.data!.toDomain();
  }
}

/// Mapper class for converting between data layer and domain layer models
class Mapper {
  // Auth Mappers - Using extension methods
  static UserM authResponseToDomain(AuthResponse response) {
    return response.toDomain();
  }

  // User Mappers - Using extension methods
  static UserM userResponseToDomain(UserResponse response) {
    return response.toDomain();
  }

  static UserRequest userDomainToRequest(UserM user) {
    return UserRequest(
      username: user.username,
      email: user.email,
      phone: user.phone,
      avatar: user.avatarUrl ?? user.avatar, // Use avatarUrl first, fallback to avatar
      fullName: user.fullName,
    );
  }

  // Wallet Mappers
  static WalletM walletResponseToDomain(WalletResponse response) {
    return WalletM(
      balance: response.data?.balance ?? 0.0,
      points: response.data?.points ?? 0.0,
      totalEarned: response.data?.totalEarned ?? 0.0,
      transactions: response.data?.transactions ?? [],
    );
  }

  // Drop Item Mappers
  static List<DropItemM> dropItemsResponseToDomain(DropItemsResponse response) {
    return response.data?.map((item) => DropItemM(
      id: item.id,
      name: item.name,
      price: item.price,
      stock: item.stock,
      maxStock: item.maxStock,
      icon: item.icon,
      type: item.type,
      rarity: item.rarity,
      pointsValue: item.pointsValue,
      isRare: item.isRare,
    )).toList() ?? [];
  }

  static DropItemM dropItemResponseToDomain(DropItemResponse response) {
    final item = response.data!;
    return DropItemM(
      id: item.id,
      name: item.name,
      price: item.price,
      stock: item.stock,
      maxStock: item.maxStock,
      icon: item.icon,
      type: item.type,
      rarity: item.rarity,
      pointsValue: item.pointsValue,
      isRare: item.isRare,
    );
  }

  // Leaderboard Mappers
  static List<LeaderboardEntryM> leaderboardResponseToDomain(LeaderboardResponse response) {
    return response.data?.map((entry) => LeaderboardEntryM(
      rank: entry.rank,
      username: entry.username,
      points: entry.points,
      avatar: entry.avatar,
      userId: entry.userId,
    )).toList() ?? [];
  }

  // Transaction Mappers
  static List<TransactionM> transactionsResponseToDomain(TransactionsResponse response) {
    return response.data?.map((transaction) => TransactionM(
      id: transaction.id,
      type: transaction.type,
      amount: transaction.amount,
      item: transaction.item,
      date: transaction.date,
      method: transaction.method,
    )).toList() ?? [];
  }

  static TransactionM transactionResponseToDomain(TransactionResponse response) {
    final transaction = response.data!;
    return TransactionM(
      id: transaction.id,
      type: transaction.type,
      amount: transaction.amount,
      item: transaction.item,
      date: transaction.date,
      method: transaction.method,
    );
  }

  static TransactionRequest transactionDomainToRequest(TransactionM transaction) {
    return TransactionRequest(
      type: transaction.type,
      amount: transaction.amount,
      item: transaction.item,
      method: transaction.method,
    );
  }

  // Drop Session Mappers
  static DropSessionM dropSessionResponseToDomain(DropSessionResponse response) {
    final session = response.data!;
    return DropSessionM(
      id: session.id,
      isActive: session.isActive,
      startTime: session.startTime,
      endTime: session.endTime,
      availableItems: session.availableItems,
      currentStock: session.currentStock,
    );
  }

  // Qafala Mappers
  static QafalaM qafalaResponseToDomain(QafalaResponse response) {
    final qafala = response.data!;
    // Map drop to DropSessionM if present
    DropSessionM? dropSession;
    if (qafala.drop != null) {
      dropSession = qafala.drop;
    }
    return QafalaM(
      id: qafala.id,
      slotKey: qafala.slotKey,
      startAt: qafala.startAt,
      endAt: qafala.endAt,
      drop: dropSession,
      template: qafala.template,
      isActive: qafala.isActive,
      timeRemaining: qafala.timeRemaining,
      timeUntilStart: qafala.timeUntilStart,
    );
  }

  // Game Stats Mappers
  static GameStatsM gameStatsResponseToDomain(GameStatsResponse response) {
    final stats = response.data!;
    return GameStatsM(
      totalDrops: stats.totalDrops,
      successfulDrops: stats.successfulDrops,
      totalPoints: stats.totalPoints,
      currentRank: stats.currentRank,
      lastDropTime: stats.lastDropTime,
    );
  }

  // Request Mappers
  static AddBalanceRequest addBalanceRequestToData(double amount, String note) {
    return AddBalanceRequest(amount: amount, note: note);
  }

  static DeductBalanceRequest deductBalanceRequestToData(double amount, String note) {
    return DeductBalanceRequest(amount: amount, note: note);
  }

  static AddPointsRequest addPointsRequestToData(double points) {
    return AddPointsRequest(points: points);
  }

  static DeductPointsRequest deductPointsRequestToData(double points) {
    return DeductPointsRequest(points: points);
  }

  static PurchaseDropItemRequest purchaseDropItemRequestToData(String itemId) {
    return PurchaseDropItemRequest(itemId: itemId);
  }

  static ParticipateDropRequest participateDropRequestToData(String itemId) {
    return ParticipateDropRequest(itemId: itemId);
  }

  // Level Mappers
  static List<LevelM> levelsResponseToDomain(LevelsResponse response, int currentUserLevel, int currentUserXP) {
    if (response.data == null) return [];
    
    return response.data!.map((levelData) {
      final isCurrent = levelData.level == currentUserLevel;
      final isCompleted = levelData.level < currentUserLevel;
      final isLocked = levelData.level > currentUserLevel;
      
      return LevelM(
        level: levelData.level,
        title: levelData.title,
        titleEn: levelData.titleEn,
        description: levelData.description,
        xpRequired: levelData.xpRequired,
        badge: LevelBadgeM(
          key: levelData.badge.key,
          name: levelData.badge.name,
          icon: levelData.badge.icon,
        ),
        rewards: levelData.rewards.map((r) => LevelRewardM(
          type: r.type,
          value: r.value,
          name: r.name,
          icon: r.icon,
        )).toList(),
        unlockFeatures: levelData.unlockFeatures,
        isActive: levelData.isActive,
        isLocked: isLocked,
        isCurrent: isCurrent,
        isCompleted: isCompleted,
      );
    }).toList();
  }
}
