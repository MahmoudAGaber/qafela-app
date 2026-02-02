import '../../domain/models/model.dart';

abstract class LocalDataSource {
  // User data
  Future<UserM?> getUser();
  Future<void> saveUser(UserM user);
  Future<void> clearUser();

  // Wallet data
  Future<WalletM?> getWallet();
  Future<void> saveWallet(WalletM wallet);
  Future<void> clearWallet();

  // Drop items cache
  Future<List<DropItemM>?> getDropItems();
  Future<void> saveDropItems(List<DropItemM> items);
  Future<void> clearDropItems();

  // Leaderboard cache
  Future<List<LeaderboardEntryM>?> getLeaderboard();
  Future<void> saveLeaderboard(List<LeaderboardEntryM> entries);
  Future<void> clearLeaderboard();

  // Game stats cache
  Future<GameStatsM?> getGameStats();
  Future<void> saveGameStats(GameStatsM stats);
  Future<void> clearGameStats();

  // Transactions cache
  Future<List<TransactionM>?> getTransactions();
  Future<void> saveTransactions(List<TransactionM> transactions);
  Future<void> clearTransactions();

  // Drop session cache
  Future<DropSessionM?> getDropSession();
  Future<void> saveDropSession(DropSessionM session);
  Future<void> clearDropSession();

  // General cache management
  Future<void> clearAll();
}
