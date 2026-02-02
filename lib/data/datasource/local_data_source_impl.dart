import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/model.dart';
import 'local_data_source.dart';

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences _sharedPreferences;

  LocalDataSourceImpl(this._sharedPreferences);

  // User data
  @override
  Future<UserM?> getUser() async {
    final userJson = _sharedPreferences.getString('user_data');
    if (userJson != null) {
      final map = jsonDecode(userJson) as Map<String, dynamic>;
      return UserM(
        id: map['id'] ?? '0',
        username: map['username'] ?? '',
        fullName: map['fullName'] ?? '',
        email: map['email'] ?? '',
        countryCode: map['countryCode'] ?? '',
        phoneNumber: map['phoneNumber'] ?? '',
        avatarUrl: map['avatarUrl'],
        points: map['points'] ?? 0,
        wallet: map['wallet'] != null
            ? Wallet(
                dinar: (map['wallet']['dinar'] ?? 0).toDouble(),
                usdMinor: map['wallet']['usdMinor'] ?? 0,
                txCount: map['wallet']['txCount'] ?? 0,
              )
            : null,
        level: map['level'] ?? 0,
        xp: map['xp'] ?? 0,
        xpToNext: map['xpToNext'] ?? 0,
        profile: map['profile'] != null
            ? Profile(
                avatarUrl: map['profile']['avatarUrl'],
                bio: map['profile']['bio'],
                bannerColor: map['profile']['bannerColor'],
              )
            : null,
        stats: map['stats'] != null
            ? Stats(
                dropsParticipated: map['stats']['dropsParticipated'] ?? 0,
                itemsPurchased: map['stats']['itemsPurchased'] ?? 0,
                barterTrades: map['stats']['barterTrades'] ?? 0,
                rewardsClaimed: map['stats']['rewardsClaimed'] ?? 0,
                badgesEarned: map['stats']['badgesEarned'] ?? 0,
                lastLevelUp: map['stats']['lastLevelUp'] != null
                    ? DateTime.tryParse(map['stats']['lastLevelUp'])
                    : null,
              )
            : null,
        avatar: map['avatar'],
        phone: map['phone'],
        balance: (map['balance'] ?? 0).toDouble(),
        totalEarned: (map['totalEarned'] ?? 0).toDouble(),
        rank: map['rank'] ?? 0,
      );
    }
    return null;
  }

  @override
  Future<void> saveUser(UserM user) async {
    final map = {
      'id': user.id,
      'username': user.username,
      'fullName': user.fullName,
      'email': user.email,
      'countryCode': user.countryCode,
      'phoneNumber': user.phoneNumber,
      'avatarUrl': user.avatarUrl,
      'points': user.points,
      'wallet': user.wallet != null
          ? {
              'dinar': user.wallet!.dinar,
              'usdMinor': user.wallet!.usdMinor,
              'txCount': user.wallet!.txCount,
            }
          : null,
      'level': user.level,
      'xp': user.xp,
      'xpToNext': user.xpToNext,
      'profile': user.profile != null
          ? {
              'avatarUrl': user.profile!.avatarUrl,
              'bio': user.profile!.bio,
              'bannerColor': user.profile!.bannerColor,
            }
          : null,
      'stats': user.stats != null
          ? {
              'dropsParticipated': user.stats!.dropsParticipated,
              'itemsPurchased': user.stats!.itemsPurchased,
              'barterTrades': user.stats!.barterTrades,
              'rewardsClaimed': user.stats!.rewardsClaimed,
              'badgesEarned': user.stats!.badgesEarned,
              'lastLevelUp': user.stats!.lastLevelUp?.toIso8601String(),
            }
          : null,
      'avatar': user.avatar,
      'phone': user.phone,
      'balance': user.balance,
      'totalEarned': user.totalEarned,
      'rank': user.rank,
    };
    await _sharedPreferences.setString('user_data', jsonEncode(map));
  }

  @override
  Future<void> clearUser() async {
    await _sharedPreferences.remove('user_data');
  }

  // Wallet data
  @override
  Future<WalletM?> getWallet() async {
    final walletJson = _sharedPreferences.getString('wallet_data');
    if (walletJson != null) {
      return WalletM.fromJson(jsonDecode(walletJson));
    }
    return null;
  }

  @override
  Future<void> saveWallet(WalletM wallet) async {
    await _sharedPreferences.setString('wallet_data', jsonEncode(wallet.toJson()));
  }

  @override
  Future<void> clearWallet() async {
    await _sharedPreferences.remove('wallet_data');
  }

  // Drop items cache
  @override
  Future<List<DropItemM>?> getDropItems() async {
    final itemsJson = _sharedPreferences.getString('drop_items');
    if (itemsJson != null) {
      final List<dynamic> itemsList = jsonDecode(itemsJson);
      return itemsList.map((item) => DropItemM.fromJson(item)).toList();
    }
    return null;
  }

  @override
  Future<void> saveDropItems(List<DropItemM> items) async {
    final itemsJson = jsonEncode(items.map((item) => item.toJson()).toList());
    await _sharedPreferences.setString('drop_items', itemsJson);
  }

  @override
  Future<void> clearDropItems() async {
    await _sharedPreferences.remove('drop_items');
  }

  // Leaderboard cache
  @override
  Future<List<LeaderboardEntryM>?> getLeaderboard() async {
    final leaderboardJson = _sharedPreferences.getString('leaderboard');
    if (leaderboardJson != null) {
      final List<dynamic> leaderboardList = jsonDecode(leaderboardJson);
      return leaderboardList.map((entry) => LeaderboardEntryM.fromJson(entry)).toList();
    }
    return null;
  }

  @override
  Future<void> saveLeaderboard(List<LeaderboardEntryM> entries) async {
    final leaderboardJson = jsonEncode(entries.map((entry) => entry.toJson()).toList());
    await _sharedPreferences.setString('leaderboard', leaderboardJson);
  }

  @override
  Future<void> clearLeaderboard() async {
    await _sharedPreferences.remove('leaderboard');
  }

  // Game stats cache
  @override
  Future<GameStatsM?> getGameStats() async {
    final statsJson = _sharedPreferences.getString('game_stats');
    if (statsJson != null) {
      return GameStatsM.fromJson(jsonDecode(statsJson));
    }
    return null;
  }

  @override
  Future<void> saveGameStats(GameStatsM stats) async {
    await _sharedPreferences.setString('game_stats', jsonEncode(stats.toJson()));
  }

  @override
  Future<void> clearGameStats() async {
    await _sharedPreferences.remove('game_stats');
  }

  // Transactions cache
  @override
  Future<List<TransactionM>?> getTransactions() async {
    final transactionsJson = _sharedPreferences.getString('transactions');
    if (transactionsJson != null) {
      final List<dynamic> transactionsList = jsonDecode(transactionsJson);
      return transactionsList.map((transaction) => TransactionM.fromJson(transaction)).toList();
    }
    return null;
  }

  @override
  Future<void> saveTransactions(List<TransactionM> transactions) async {
    final transactionsJson = jsonEncode(transactions.map((transaction) => transaction.toJson()).toList());
    await _sharedPreferences.setString('transactions', transactionsJson);
  }

  @override
  Future<void> clearTransactions() async {
    await _sharedPreferences.remove('transactions');
  }

  // Drop session cache
  @override
  Future<DropSessionM?> getDropSession() async {
    final sessionJson = _sharedPreferences.getString('drop_session');
    if (sessionJson != null) {
      return DropSessionM.fromJson(jsonDecode(sessionJson));
    }
    return null;
  }

  @override
  Future<void> saveDropSession(DropSessionM session) async {
    await _sharedPreferences.setString('drop_session', jsonEncode(session.toJson()));
  }

  @override
  Future<void> clearDropSession() async {
    await _sharedPreferences.remove('drop_session');
  }

  // General cache management
  @override
  Future<void> clearAll() async {
    await _sharedPreferences.clear();
  }
}
