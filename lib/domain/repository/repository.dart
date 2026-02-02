import 'package:dartz/dartz.dart';
import '../../data/network/requests.dart';
import '../models/model.dart';
import '../usecases/BaseUsecase.dart';

abstract class Repository {
  // Auth related
  Future<Either<Failture, UserM>> register(RegisterRequest request);
  Future<Either<Failture, UserM>> login(LoginRequest request);
  
  // User related
  Future<Either<Failture, UserM>> getUser();
  Future<Either<Failture, UserM>> updateUser(UserM user);
  
  // Wallet related
  Future<Either<Failture, WalletM>> getWallet();
  Future<Either<Failture, WalletM>> addBalance(double amount, String note);
  Future<Either<Failture, WalletM>> deductBalance(double amount, String note);
  Future<Either<Failture, WalletM>> addPoints(double points);
  Future<Either<Failture, WalletM>> deductPoints(double points);
  
  // Drop items related
  Future<Either<Failture, List<DropItemM>>> getDropItems();
  Future<Either<Failture, DropPurchaseM>> purchaseDropItem(String dropId, String itemId);
  Future<Either<Failture, List<DropHistoryEntryM>>> getDropHistory();
  Future<Either<Failture, List<DropPurchaseEntryM>>> getDropPurchases(String dropId);
  
  // Leaderboard related (legacy)
  Future<Either<Failture, List<LeaderboardEntryM>>> getLeaderboard();
  Future<Either<Failture, int>> getUserRank();
  
  // Weekly leaderboard related
  Future<Either<Failture, WeeklyLeaderboardM>> getWeeklyLeaderboard({int? limit});
  Future<Either<Failture, UserWeeklyRankM>> getUserWeeklyRank();
  Future<Either<Failture, SeasonM>> getCurrentSeason();
  Future<Either<Failture, WithdrawResponseM>> withdrawWeeklyPoints();
  Future<Either<Failture, LastWeekWinnerM?>> getLastWeekWinner();
  
  // Drop session related
  Future<Either<Failture, DropSessionM>> getCurrentDropSession();
  Future<Either<Failture, DropSessionM>> participateInDrop(String itemId);
  
  // Qafala related
  Future<Either<Failture, QafalaM>> getCurrentQafala();
  
  // Game stats related
  Future<Either<Failture, GameStatsM>> getGameStats();
  
  // Transactions related
  Future<Either<Failture, List<TransactionM>>> getTransactions();
  Future<Either<Failture, TransactionM>> addTransaction(TransactionM transaction);
  
  // Levels related
  Future<Either<Failture, List<LevelM>>> getLevels();
  
  // Daily login
  Future<Either<Failture, Map<String, dynamic>>> dailyLogin(); // Returns { streakUpdated, xpAwarded, currentStreak }

  // Inventory and barter
  Future<Either<Failture, List<InventoryItemM>>> getInventory();
  Future<Either<Failture, List<BarterRecipeM>>> getBarterRecipes();
  Future<Either<Failture, List<BarterHistoryEntryM>>> getBarterHistory();
  Future<Either<Failture, BarterItemMetaM>> previewBarter(String item1Key, String item2Key);
  Future<Either<Failture, BarterItemMetaM>> confirmBarter(String item1Key, String item2Key);
  Future<Either<Failture, int>> useBarter(String key);
}
