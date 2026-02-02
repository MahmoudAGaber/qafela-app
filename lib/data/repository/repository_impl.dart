import 'package:dartz/dartz.dart';
import '../../domain/models/model.dart';
import '../../domain/repository/repository.dart';
import '../../domain/usecases/BaseUsecase.dart';
import '../../app/app_prefs.dart';
import '../../app/di.dart';
import '../datasource/local_data_source.dart';
import '../datasource/remote_data_source.dart';
import '../mapper/mapper.dart';
import '../network/requests.dart';
import '../services/network_info.dart';

class RepositoryImpl implements Repository {
  final RemoteDataSource _remoteDataSource;
  final LocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  RepositoryImpl(this._remoteDataSource, this._localDataSource, this._networkInfo);

  @override
  Future<Either<Failture, UserM>> register(RegisterRequest request) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.register(request);
      
      // Check if response has error status
      if (response.code != 201 && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data?.user != null && response.data?.tokens != null) {
        final user = Mapper.authResponseToDomain(response);
        
        // Save tokens
        final appPrefs = getIt<AppPrefs>();
        appPrefs.setToken(response.data!.tokens!.access);
        if (response.data!.tokens!.refresh.isNotEmpty) {
          appPrefs.setRefreshToken(response.data!.tokens!.refresh);
        }
        
        // Save user
        await _localDataSource.saveUser(user);
        return Right(user);
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, UserM>> login(LoginRequest request) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.login(request);
      
      // Check if response has error status
      if (response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data?.user != null && response.data?.tokens != null) {
        final user = Mapper.authResponseToDomain(response);
        
        // Save tokens
        final appPrefs = getIt<AppPrefs>();
        appPrefs.setToken(response.data!.tokens!.access);
        if (response.data!.tokens!.refresh.isNotEmpty) {
          appPrefs.setRefreshToken(response.data!.tokens!.refresh);
        }
        
        // Save user
        await _localDataSource.saveUser(user);
        return Right(user);
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, UserM>> getUser() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      // Return local user if available
      final localUser = await _localDataSource.getUser();
      if (localUser != null) {
        return Right(localUser);
      }
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getUser();
      
      // Check if response has error status
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data != null) {
        final user = Mapper.userResponseToDomain(response);
        await _localDataSource.saveUser(user);
        return Right(user);
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      // Fallback to local user on error
      final localUser = await _localDataSource.getUser();
      if (localUser != null) {
        return Right(localUser);
      }
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, UserM>> updateUser(UserM user) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      // Always include avatar field
      // Priority: use avatar (file path) if it exists and is a file path, otherwise avatarUrl (URL), otherwise null
      // This ensures the field is always sent in the request
      final isFilePath = user.avatar?.isNotEmpty == true && 
          (user.avatar!.startsWith('/') || !user.avatar!.startsWith('http'));
      
      final avatarValue = isFilePath
          ? user.avatar // Use file path for upload
          : (user.avatarUrl?.isNotEmpty == true ? user.avatarUrl : user.avatar); // Use URL or fallback
      
      final request = UserRequest(
        username: user.username,
        fullName: user.fullName,
        email: user.email,
        phone: user.phone,
        avatar: avatarValue, // File path or URL or null
      );
      final response = await _remoteDataSource.updateUser(request);
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        final updatedUser = Mapper.userResponseToDomain(response);
        await _localDataSource.saveUser(updatedUser);
        return Right(updatedUser);
      }
      return Left(const Failture(0, 'No user data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WalletM>> getWallet() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      final localWallet = await _localDataSource.getWallet();
      if (localWallet != null) {
        return Right(localWallet);
      }
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final userResponse = await _remoteDataSource.getUser();
      if (userResponse.status != 'success' && userResponse.code != 200) {
        return Left(Failture(userResponse.code, userResponse.message));
      }
      if (userResponse.data != null) {
        final user = Mapper.userResponseToDomain(userResponse);
        final wallet = WalletM(
          balance: user.wallet?.dinar ?? 0.0,
          points: user.points.toDouble(),
          totalEarned: 0.0,
          transactions: const [],
        );
        await _localDataSource.saveWallet(wallet);
        return Right(wallet);
      }
      return Left(const Failture(0, 'No wallet data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WalletM>> addBalance(double amount, String note) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = AddBalanceRequest(amount: amount, note: note);
      final response = await _remoteDataSource.addBalance(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        final cached = await _localDataSource.getWallet();
        final updated = WalletM(
          balance: response.data!.balance,
          points: cached?.points ?? response.data!.points,
          totalEarned: response.data!.totalEarned,
          transactions: response.data!.transactions,
        );
        await _localDataSource.saveWallet(updated);
        return Right(updated);
      }
      return Left(const Failture(0, 'No wallet data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WalletM>> deductBalance(double amount, String note) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = DeductBalanceRequest(amount: amount, note: note);
      final response = await _remoteDataSource.deductBalance(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        await _localDataSource.saveWallet(response.data!);
        return Right(response.data!);
      }
      return Left(const Failture(0, 'No wallet data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WalletM>> addPoints(double points) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = AddPointsRequest(points: points);
      final response = await _remoteDataSource.addPoints(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        await _localDataSource.saveWallet(response.data!);
        return Right(response.data!);
      }
      return Left(const Failture(0, 'No wallet data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WalletM>> deductPoints(double points) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = DeductPointsRequest(points: points);
      final response = await _remoteDataSource.deductPoints(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        await _localDataSource.saveWallet(response.data!);
        return Right(response.data!);
      }
      return Left(const Failture(0, 'No wallet data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<DropItemM>>> getDropItems() async {
    // Using mock data - API disabled
    final localItems = await _localDataSource.getDropItems();
    if (localItems != null && localItems.isNotEmpty) {
      return Right(localItems);
    }
    // Return mock data
    final mockItems = _getMockDropItems();
    await _localDataSource.saveDropItems(mockItems);
    return Right(mockItems);
  }

  // Mock drop items for development
  List<DropItemM> _getMockDropItems() {
    return [
      DropItemM(
        id: 'i1',
        name: 'تميمة الجمل',
        price: 150,
        stock: 23,
        maxStock: 50,
        icon: '🐪',
        type: 'item',
        rarity: ItemRarity.common,
        pointsValue: 50,
      ),
      DropItemM(
        id: 'i2',
        name: 'بطاقة هدايا',
        price: 50, // Changed from 500 points to 50 dinars
        stock: 40,
        maxStock: 50,
        icon: '🎁',
        type: 'item',
        rarity: ItemRarity.rare,
        pointsValue: 200,
      ),
      DropItemM(
        id: 'i3',
        name: 'فسيلة نخل',
        price: 1200,
        stock: 5,
        maxStock: 50,
        icon: '🌴',
        type: 'item',
        rarity: ItemRarity.legendary,
        pointsValue: 500,
      ),
      DropItemM(
        id: 'i4',
        name: 'قهوة عربية',
        price: 50,
        stock: 0,
        maxStock: 50,
        icon: '☕',
        type: 'item',
        rarity: ItemRarity.common,
        pointsValue: 20,
      ),
    ];
  }

  @override
  Future<Either<Failture, DropPurchaseM>> purchaseDropItem(String dropId, String itemId) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = DropBuyRequest(itemId: itemId, qty: 1);
      final response = await _remoteDataSource.buyDropItem(dropId, request);
      if (response['ok'] != true) {
        return Left(Failture(0, response['error']?.toString() ?? 'BUY_FAILED'));
      }
      final stockLeft = (response['stockLeft'] ?? 0) as int;
      final userPoints = (response['user']?['points'] as num?)?.toInt();
      return Right(DropPurchaseM(stockLeft: stockLeft, points: userPoints));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<DropHistoryEntryM>>> getDropHistory() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getDropHistory();
      final items = (response['history'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((entry) {
            final user = entry['user'] as Map<String, dynamic>? ?? {};
            return DropHistoryEntryM(
              id: entry['id']?.toString() ?? '',
              name: entry['name']?.toString() ?? 'قافلة',
              startsAt: DateTime.parse(entry['startsAt']?.toString() ?? DateTime.now().toIso8601String()),
              endsAt: DateTime.parse(entry['endsAt']?.toString() ?? DateTime.now().toIso8601String()),
              status: entry['status']?.toString() ?? 'completed',
              participated: user['participated'] == true,
              totalItems: user['totalItems'] ?? 0,
              totalSpent: user['totalSpent'] ?? 0,
              slot: entry['slot']?.toString() ?? '',
            );
          })
          .toList();
      return Right(items);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<DropPurchaseEntryM>>> getDropPurchases(String dropId) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getDropPurchases(dropId);
      final purchases = (response['purchases'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((entry) {
            final item = entry['item'] as Map<String, dynamic>?;
            return DropPurchaseEntryM(
              id: entry['id']?.toString() ?? '',
              itemId: entry['itemId']?.toString() ?? '',
              qty: entry['qty'] ?? 0,
              costDinar: entry['costDinar'] ?? 0,
              pointsGained: entry['pointsGained'] ?? 0,
              createdAt: DateTime.parse(entry['createdAt']?.toString() ?? DateTime.now().toIso8601String()),
              item: item == null
                  ? null
                  : DropPurchaseItemMetaM(
                      title: item['title']?.toString() ?? 'عنصر',
                      rarity: item['rarity']?.toString(),
                      visualId: item['visualId']?.toString(),
                      imageUrl: item['imageUrl']?.toString(),
                      barter: item['barter'] == true,
                      givesPoints: item['givesPoints'] ?? 0,
                    ),
            );
          })
          .toList();
      return Right(purchases);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<LeaderboardEntryM>>> getLeaderboard() async {
    // Using mock data - API disabled
    final localLeaderboard = await _localDataSource.getLeaderboard();
    if (localLeaderboard != null && localLeaderboard.isNotEmpty) {
      return Right(localLeaderboard);
    }
    // Return mock leaderboard
    final mockLeaderboard = [
      LeaderboardEntryM(rank: 1, username: 'خالد يوسف', points: 15000, userId: '1'),
      LeaderboardEntryM(rank: 2, username: 'منى سعيد', points: 14800,userId: '2'),
      LeaderboardEntryM(rank: 3, username: 'عمر علي', points: 14200,userId: '3'),
      LeaderboardEntryM(rank: 4, username: 'سارة أحمد', points: 13500,userId: '4'),
      LeaderboardEntryM(rank: 5, username: 'محمد علي', points: 13000,userId: '5'),
    ];
    await _localDataSource.saveLeaderboard(mockLeaderboard);
    return Right(mockLeaderboard);
  }

  @override
  Future<Either<Failture, int>> getUserRank() async {
    // Using mock data - API disabled
    return Right(42); // Mock rank
  }

  @override
  Future<Either<Failture, WeeklyLeaderboardM>> getWeeklyLeaderboard({int? limit}) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getWeeklyLeaderboard(limit: limit);
      
      if (response.code != 200 || response.data == null) {
        return Left(Failture(response.code, response.message));
      }

      return Right(response.data!);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, UserWeeklyRankM>> getUserWeeklyRank() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getUserWeeklyRank();
      
      if (response.code != 200 || response.data == null) {
        return Left(Failture(response.code, response.message));
      }

      return Right(response.data!);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, SeasonM>> getCurrentSeason() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getCurrentSeason();
      
      if (response.code != 200 || response.data == null) {
        return Left(Failture(response.code, response.message));
      }

      return Right(response.data!);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, WithdrawResponseM>> withdrawWeeklyPoints() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.withdrawWeeklyPoints();
      
      if (response.code != 200 || response.data == null) {
        return Left(Failture(response.code, response.message));
      }

      return Right(response.data!);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, LastWeekWinnerM?>> getLastWeekWinner() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Right(null); // Return null if no connection
    }

    try {
      final response = await _remoteDataSource.getLastWeekWinner();
      
      if (response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      return Right(response.data);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, DropSessionM>> getCurrentDropSession() async {
    // Using mock data - API disabled
    final localSession = await _localDataSource.getDropSession();
    if (localSession != null) {
      return Right(localSession);
    }
    // Return mock data
    final mockSession = _getMockDropSession();
    await _localDataSource.saveDropSession(mockSession);
    return Right(mockSession);
  }

  // Mock data for development when API is unavailable
  DropSessionM _getMockDropSession() {
    return DropSessionM(
      id: 'mock-session-1',
      isActive: true,
      startTime: DateTime.now().subtract(const Duration(hours: 1)),
      endTime: DateTime.now().add(const Duration(hours: 2, minutes: 15, seconds: 45)),
      availableItems: _getMockDropItems(),
      currentStock: 12,
    );
  }

  @override
  Future<Either<Failture, DropSessionM>> participateInDrop(String itemId) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = ParticipateDropRequest(itemId: itemId);
      final response = await _remoteDataSource.participateInDrop(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        await _localDataSource.saveDropSession(response.data!);
        return Right(response.data!);
      }
      return Left(const Failture(0, 'No drop session data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, QafalaM>> getCurrentQafala() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getCurrentQafala();
      
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data != null) {
        final qafala = Mapper.qafalaResponseToDomain(response);
        return Right(qafala);
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, GameStatsM>> getGameStats() async {
    // Using mock data - API disabled
    final localStats = await _localDataSource.getGameStats();
    if (localStats != null) {
      return Right(localStats);
    }
    // Return mock game stats
    final mockStats = GameStatsM(
      totalDrops: 15,
      successfulDrops: 12,
      totalPoints: 12450,
      currentRank: 42,
      lastDropTime: DateTime.now().subtract(const Duration(hours: 2)),
    );
    await _localDataSource.saveGameStats(mockStats);
    return Right(mockStats);
  }

  @override
  Future<Either<Failture, List<TransactionM>>> getTransactions() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      final localTransactions = await _localDataSource.getTransactions();
      if (localTransactions != null && localTransactions.isNotEmpty) {
        return Right(localTransactions);
      }
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getTransactions();
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }
      final transactions = response.data ?? [];
      await _localDataSource.saveTransactions(transactions);
      return Right(transactions);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<LevelM>>> getLevels() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getLevels();
      
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data != null) {
        // Get current user level and XP for mapping
        final userResult = await getUser();
        final currentUserLevel = userResult.fold((_) => 1, (user) => user.level);
        final currentUserXP = userResult.fold((_) => 0, (user) {
          // Calculate total XP (current level XP + user's current XP)
          // For now, we'll use a simple calculation
          return user.xp;
        });
        
        final levels = Mapper.levelsResponseToDomain(response, currentUserLevel, currentUserXP);
        return Right(levels);
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, Map<String, dynamic>>> dailyLogin() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.dailyLogin();
      
      if (response.status != 'success' && response.code != 200) {
        return Left(Failture(response.code, response.message));
      }

      if (response.data != null) {
        return Right({
          'streakUpdated': response.data!.streakUpdated,
          'xpAwarded': response.data!.xpAwarded,
          'currentStreak': response.data!.currentStreak,
        });
      }
      
      return Left(Failture(response.code, response.message));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<InventoryItemM>>> getInventory() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getInventory();
      final inventory = response['inventory'] as Map<String, dynamic>? ?? {};
      final items = (inventory['items'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((item) {
            return InventoryItemM(
              itemId: item['itemId']?.toString(),
              typeKey: item['typeKey']?.toString(),
              title: item['title']?.toString() ?? 'عنصر',
              icon: item['icon']?.toString(),
              rarity: item['rarity']?.toString(),
              points: item['points'] ?? 0,
              qty: item['qty'] ?? 0,
              kind: item['kind']?.toString() ?? 'drop',
            );
          })
          .toList();
      return Right(items);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<BarterRecipeM>>> getBarterRecipes() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getBarterRecipes();
      final recipes = (response['recipes'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((recipe) {
            final inputs = (recipe['inputs'] as List<dynamic>? ?? [])
                .whereType<Map<String, dynamic>>()
                .map((input) => BarterItemMetaM(
                      key: input['key']?.toString() ?? '',
                      name: input['name']?.toString() ?? '',
                      icon: input['icon']?.toString(),
                      rarity: input['rarity']?.toString(),
                      points: input['points'] ?? 0,
                    ))
                .toList();
            final result = recipe['result'] as Map<String, dynamic>? ?? {};
            return BarterRecipeM(
              inputs: inputs,
              result: BarterItemMetaM(
                key: result['key']?.toString() ?? '',
                name: result['name']?.toString() ?? '',
                icon: result['icon']?.toString(),
                rarity: result['rarity']?.toString(),
                points: result['points'] ?? 0,
              ),
            );
          })
          .toList();
      return Right(recipes);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, List<BarterHistoryEntryM>>> getBarterHistory() async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final response = await _remoteDataSource.getBarterHistory();
      final history = (response['history'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((entry) {
            final inputs = (entry['inputs'] as List<dynamic>? ?? [])
                .whereType<Map<String, dynamic>>()
                .map((input) => BarterItemMetaM(
                      key: input['key']?.toString() ?? '',
                      name: input['name']?.toString() ?? '',
                      icon: input['icon']?.toString(),
                      rarity: input['rarity']?.toString(),
                      points: input['points'] ?? 0,
                    ))
                .toList();
            final result = entry['result'] as Map<String, dynamic>? ?? {};
            return BarterHistoryEntryM(
              id: entry['id']?.toString() ?? '',
              createdAt: DateTime.parse(entry['createdAt']?.toString() ?? DateTime.now().toIso8601String()),
              used: entry['used'] == true,
              inputs: inputs,
              result: BarterItemMetaM(
                key: result['key']?.toString() ?? '',
                name: result['name']?.toString() ?? '',
                icon: result['icon']?.toString(),
                rarity: result['rarity']?.toString(),
                points: result['points'] ?? 0,
              ),
            );
          })
          .toList();
      return Right(history);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, BarterItemMetaM>> previewBarter(String item1Key, String item2Key) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = BarterPairRequest(item1Key: item1Key, item2Key: item2Key);
      final response = await _remoteDataSource.previewBarter(request);
      if (response['ok'] != true) {
        return Left(Failture(0, response['error']?.toString() ?? 'BARTER_FAILED'));
      }
      final result = response['result'] as Map<String, dynamic>? ?? {};
      return Right(BarterItemMetaM(
        key: result['key']?.toString() ?? '',
        name: result['name']?.toString() ?? '',
        icon: result['icon']?.toString(),
        rarity: result['rarity']?.toString(),
        points: result['points'] ?? 0,
      ));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, BarterItemMetaM>> confirmBarter(String item1Key, String item2Key) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = BarterPairRequest(item1Key: item1Key, item2Key: item2Key);
      final response = await _remoteDataSource.confirmBarter(request);
      if (response['ok'] != true) {
        return Left(Failture(0, response['error']?.toString() ?? 'BARTER_FAILED'));
      }
      final result = response['result'] as Map<String, dynamic>? ?? {};
      return Right(BarterItemMetaM(
        key: result['key']?.toString() ?? '',
        name: result['name']?.toString() ?? '',
        icon: result['icon']?.toString(),
        rarity: result['rarity']?.toString(),
        points: result['points'] ?? 0,
      ));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  @override
  Future<Either<Failture, int>> useBarter(String key) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = BarterUseRequest(key: key);
      final response = await _remoteDataSource.useBarter(request);
      if (response['ok'] != true) {
        return Left(Failture(0, response['error']?.toString() ?? 'BARTER_FAILED'));
      }
      return Right(response['points'] ?? 0);
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }

  // Mock transactions for development
  List<TransactionM> _getMockTransactions() {
    final now = DateTime.now();
    return [
      TransactionM(
        id: 'txn-1',
        type: 'points',
        amount: 500.0,
        item: 'مكافأة يومية',
        date: now.subtract(const Duration(hours: 2)),
        method: 'reward',
      ),
      TransactionM(
        id: 'txn-2',
        type: 'balance',
        amount: 100.0,
        item: 'شحن رصيد',
        date: now.subtract(const Duration(hours: 5)),
        method: 'top-up',
      ),
      TransactionM(
        id: 'txn-3',
        type: 'points',
        amount: -200.0,
        item: 'شراء معدات',
        date: now.subtract(const Duration(days: 1)),
        method: 'purchase',
      ),
      TransactionM(
        id: 'txn-4',
        type: 'balance',
        amount: 250.0,
        item: 'مكافأة مهمة',
        date: now.subtract(const Duration(days: 1, hours: 3)),
        method: 'reward',
      ),
      TransactionM(
        id: 'txn-5',
        type: 'points',
        amount: 1000.0,
        item: 'مكافأة أسبوعية',
        date: now.subtract(const Duration(days: 2)),
        method: 'reward',
      ),
      TransactionM(
        id: 'txn-6',
        type: 'balance',
        amount: -50.0,
        item: 'خصم رصيد',
        date: now.subtract(const Duration(days: 2, hours: 5)),
        method: 'deduction',
      ),
      TransactionM(
        id: 'txn-7',
        type: 'points',
        amount: 750.0,
        item: 'مكافأة إنجاز',
        date: now.subtract(const Duration(days: 3)),
        method: 'achievement',
      ),
      TransactionM(
        id: 'txn-8',
        type: 'balance',
        amount: 150.0,
        item: 'تحويل بنكي',
        date: now.subtract(const Duration(days: 4)),
        method: 'transfer',
      ),
      TransactionM(
        id: 'txn-9',
        type: 'points',
        amount: -150.0,
        item: 'تعزيز مستوى',
        date: now.subtract(const Duration(days: 5)),
        method: 'boost',
      ),
      TransactionM(
        id: 'txn-10',
        type: 'balance',
        amount: 300.0,
        item: 'مكافأة خاصة',
        date: now.subtract(const Duration(days: 6)),
        method: 'special',
      ),
    ];
  }

  @override
  Future<Either<Failture, TransactionM>> addTransaction(TransactionM transaction) async {
    final hasConnection = await _networkInfo.isConnected;
    if (!hasConnection) {
      return Left(const Failture(0, 'No internet connection'));
    }

    try {
      final request = TransactionRequest(
        type: transaction.type,
        amount: transaction.amount,
        item: transaction.item,
        method: transaction.method,
      );
      final response = await _remoteDataSource.addTransaction(request);
      if (response.error) {
        return Left(Failture(response.code, response.message));
      }
      if (response.data != null) {
        return Right(response.data!);
      }
      return Left(const Failture(0, 'No transaction data received'));
    } catch (e) {
      return Left(Failture(0, e.toString()));
    }
  }
}
