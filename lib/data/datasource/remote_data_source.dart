import '../network/app_api.dart';
import '../network/requests.dart';
import '../response/responses.dart';

abstract class RemoteDataSource {
  // Auth endpoints
  Future<AuthResponse> register(RegisterRequest request);
  Future<AuthResponse> login(LoginRequest request);
  
  // User endpoints
  Future<UserResponse> getUser();
  Future<UserResponse> updateUser(UserRequest request);
  
  // Wallet endpoints
  Future<WalletResponse> getWallet();
  Future<WalletResponse> addBalance(AddBalanceRequest request);
  Future<WalletResponse> deductBalance(DeductBalanceRequest request);
  Future<WalletResponse> addPoints(AddPointsRequest request);
  Future<WalletResponse> deductPoints(DeductPointsRequest request);
  
  // Drop items endpoints
  Future<DropItemsResponse> getDropItems();
  Future<DropItemResponse> purchaseDropItem(PurchaseDropItemRequest request);

  // Drop purchase (new backend)
  Future<Map<String, dynamic>> buyDropItem(String dropId, DropBuyRequest request);
  Future<Map<String, dynamic>> getDropHistory();
  Future<Map<String, dynamic>> getDropPurchases(String dropId);
  
  // Leaderboard endpoints (legacy)
  Future<LeaderboardResponse> getLeaderboard();
  Future<UserRankResponse> getUserRank();
  
  // Weekly leaderboard endpoints
  Future<WeeklyLeaderboardResponse> getWeeklyLeaderboard({int? limit});
  Future<UserWeeklyRankResponse> getUserWeeklyRank();
  Future<SeasonResponse> getCurrentSeason();
  Future<WithdrawResponse> withdrawWeeklyPoints();
  Future<LastWeekWinnerResponse> getLastWeekWinner();
  
  // Drop session endpoints
  Future<DropSessionResponse> getCurrentDropSession();
  Future<DropSessionResponse> participateInDrop(ParticipateDropRequest request);
  
  // Qafala endpoints
  Future<QafalaResponse> getCurrentQafala();
  
  // Game stats endpoints
  Future<GameStatsResponse> getGameStats();
  
  // Transactions endpoints
  Future<TransactionsResponse> getTransactions();
  Future<TransactionResponse> addTransaction(TransactionRequest request);
  
  // Levels endpoints
  Future<LevelsResponse> getLevels();
  
  // Daily login endpoint
  Future<DailyLoginResponse> dailyLogin();

  // Inventory and barter endpoints
  Future<Map<String, dynamic>> getInventory();
  Future<Map<String, dynamic>> getBarterRecipes();
  Future<Map<String, dynamic>> getBarterHistory();
  Future<Map<String, dynamic>> previewBarter(BarterPairRequest request);
  Future<Map<String, dynamic>> confirmBarter(BarterPairRequest request);
  Future<Map<String, dynamic>> useBarter(BarterUseRequest request);
}
