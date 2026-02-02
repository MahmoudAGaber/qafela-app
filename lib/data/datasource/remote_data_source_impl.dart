import 'dart:io';
import 'package:dio/dio.dart';
import '../../app/app_const.dart';
import '../../domain/models/model.dart';
import '../network/requests.dart';
import '../response/responses.dart';
import 'remote_data_source.dart';

class RemoteDataSourceImpl implements RemoteDataSource {
  final Dio _dio;

  RemoteDataSourceImpl(this._dio);

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      // Create FormData for multipart/form-data
      final formData = FormData.fromMap({
        'username': request.username,
        'fullName': request.fullName,
        'email': request.email,
        'countryCode': request.countryCode,
        'phoneNumber': request.phoneNumber,
        'password': request.password,
      });

      // Add avatar file if provided
      if (request.avatar != null && request.avatar!.isNotEmpty) {
        final file = File(request.avatar!);
        if (await file.exists()) {
          formData.files.add(MapEntry(
            'avatar',
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          ));
        }
      }

      final response = await _dio.post(
        AppConst.register,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      );
      return AuthResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      AppConst.login,
      data: request.toJson(),
    );
    return AuthResponse.fromJson(response.data);
  }

  @override
  Future<UserResponse> getUser() async {
    final response = await _dio.get(AppConst.userMe);
    return UserResponse.fromJson(response.data);
  }

  @override
  Future<UserResponse> updateUser(UserRequest request) async {
    try {
      // Create FormData for multipart/form-data if avatar is a file path
      if (request.avatar != null && request.avatar!.isNotEmpty) {
        // Check if it's a file path (starts with /) - actual file to upload
        final file = File(request.avatar!);
        if (await file.exists()) {
          // It's a local file, upload it as multipart
          final formData = FormData.fromMap({
            'username': request.username,
            'fullName': request.fullName,
            'email': request.email,
            if (request.phone != null) 'phone': request.phone,
          });

          formData.files.add(MapEntry(
            'avatar',
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          ));

          final response = await _dio.put(
            AppConst.updateUser,
            data: formData,
            options: Options(
              contentType: 'multipart/form-data',
            ),
          );
          return UserResponse.fromJson(response.data);
        } else if (request.avatar!.startsWith('assets/')) {
          // It's an asset path (like assets/avatars/avatar_1.jpeg)
          // Send as JSON with avatarUrl field
          final requestData = <String, dynamic>{
            'username': request.username,
            'fullName': request.fullName,
            'email': request.email,
            if (request.phone != null) 'phone': request.phone,
            'avatarUrl': request.avatar, // Send asset path as avatarUrl
          };
          
          final response = await _dio.put(
            AppConst.updateUser,
            data: requestData,
          );
          return UserResponse.fromJson(response.data);
        } else {
          // It's a URL or existing avatarUrl, send as JSON - always include avatarUrl
          final requestData = <String, dynamic>{
            'username': request.username,
            'fullName': request.fullName,
            'email': request.email,
            if (request.phone != null) 'phone': request.phone,
          };
          
          // Always include avatarUrl, even if null
          requestData['avatarUrl'] = request.avatar;
          
          final response = await _dio.put(
            AppConst.updateUser,
            data: requestData,
          );
          return UserResponse.fromJson(response.data);
        }
      } else {
        // No avatar file, send as JSON but always include avatarUrl field
        final requestData = <String, dynamic>{
          'username': request.username,
          'fullName': request.fullName,
          'email': request.email,
          if (request.phone != null) 'phone': request.phone,
        };
        
        // Always include avatarUrl, even if null
        requestData['avatarUrl'] = request.avatar;
        
        final response = await _dio.put(
          AppConst.updateUser,
          data: requestData,
        );
        return UserResponse.fromJson(response.data);
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<WalletResponse> getWallet() async {
    final response = await _dio.get(AppConst.userMe);
    final data = response.data as Map<String, dynamic>;
    final user = data['data'] as Map<String, dynamic>?;
    final wallet = user?['wallet'] as Map<String, dynamic>? ?? {};
    final points = user?['points'] ?? 0;
    return WalletResponse.fromJson({
      'status': data['status'] ?? 'success',
      'message': data['message'] ?? 'Wallet retrieved successfully',
      'code': data['code'] ?? response.statusCode ?? 200,
      'data': {
        'balance': (wallet['dinar'] ?? 0).toDouble(),
        'points': (points ?? 0).toDouble(),
        'totalEarned': 0.0,
        'transactions': const [],
      },
    });
  }

  @override
  Future<WalletResponse> addBalance(AddBalanceRequest request) async {
    final response = await _dio.post('${AppConst.wallet}/topup', data: {
      'amount': request.amount.round(),
    });
    final data = response.data as Map<String, dynamic>;
    final wallet = data['wallet'] as Map<String, dynamic>? ?? {};
    final points = data['points'] ?? 0;
    return WalletResponse.fromJson({
      'status': data['ok'] == true ? 'success' : 'error',
      'message': data['error']?.toString() ?? 'Wallet updated',
      'code': response.statusCode ?? 200,
      'data': {
        'balance': (wallet['dinar'] ?? 0).toDouble(),
        'points': (points ?? 0).toDouble(),
        'totalEarned': 0.0,
        'transactions': const [],
      },
    });
  }

  @override
  Future<WalletResponse> deductBalance(DeductBalanceRequest request) async {
    final response = await _dio.post('${AppConst.wallet}/exchange', data: {
      'direction': 'qd_to_usd',
      'amountQd': request.amount.round(),
    });
    final data = response.data as Map<String, dynamic>;
    final wallet = data['wallet'] as Map<String, dynamic>? ?? {};
    return WalletResponse.fromJson({
      'status': data['ok'] == true ? 'success' : 'error',
      'message': data['error']?.toString() ?? 'Wallet updated',
      'code': response.statusCode ?? 200,
      'data': {
        'balance': (wallet['dinar'] ?? 0).toDouble(),
        'points': 0.0,
        'totalEarned': 0.0,
        'transactions': const [],
      },
    });
  }

  @override
  Future<WalletResponse> addPoints(AddPointsRequest request) async {
    final response = await _dio.post('${AppConst.wallet}/add-points', data: request.toJson());
    return WalletResponse.fromJson(response.data);
  }

  @override
  Future<WalletResponse> deductPoints(DeductPointsRequest request) async {
    final response = await _dio.post('${AppConst.wallet}/deduct-points', data: request.toJson());
    return WalletResponse.fromJson(response.data);
  }

  @override
  Future<DropItemsResponse> getDropItems() async {
    final response = await _dio.get(AppConst.dropItems);
    return DropItemsResponse.fromJson(response.data);
  }

  @override
  Future<DropItemResponse> purchaseDropItem(PurchaseDropItemRequest request) async {
    final response = await _dio.post('${AppConst.dropItems}/purchase', data: request.toJson());
    return DropItemResponse.fromJson(response.data);
  }

  @override
  Future<Map<String, dynamic>> buyDropItem(String dropId, DropBuyRequest request) async {
    final response = await _dio.post('${AppConst.drops}/$dropId/buy', data: request.toJson());
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getDropHistory() async {
    final response = await _dio.get('${AppConst.drops}/history');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getDropPurchases(String dropId) async {
    final response = await _dio.get('${AppConst.drops}/$dropId/purchases');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<LeaderboardResponse> getLeaderboard() async {
    final response = await _dio.get(AppConst.leaderboard);
    return LeaderboardResponse.fromJson(response.data);
  }

  @override
  Future<UserRankResponse> getUserRank() async {
    final response = await _dio.get('${AppConst.leaderboard}/user-rank');
    return UserRankResponse.fromJson(response.data);
  }

  @override
  Future<WeeklyLeaderboardResponse> getWeeklyLeaderboard({int? limit}) async {
    final queryParams = limit != null ? '?limit=$limit' : '';
    final response = await _dio.get('${AppConst.leaderboardWeekly}$queryParams');
    // Backend returns { season, top, numberOfWinners } directly (not wrapped in BaseResponse)
    // Wrap it in WeeklyLeaderboardResponse format
    final weeklyLeaderboard = WeeklyLeaderboardM.fromJson(response.data);
    return WeeklyLeaderboardResponse(
      message: 'Success',
      status: 'success',
      code: 200,
      data: weeklyLeaderboard,
    );
  }

  @override
  Future<UserWeeklyRankResponse> getUserWeeklyRank() async {
    final response = await _dio.get(AppConst.leaderboardWeeklyMe);
    // Backend returns { username, points, rank } directly
    final userRank = UserWeeklyRankM.fromJson(response.data);
    return UserWeeklyRankResponse(
      message: 'Success',
      status: 'success',
      code: 200,
      data: userRank,
    );
  }

  @override
  Future<SeasonResponse> getCurrentSeason() async {
    final response = await _dio.get(AppConst.leaderboardSeason);
    // Backend returns { id, startAt, endAt, finalized, now } directly
    final season = SeasonM.fromJson(response.data);
    return SeasonResponse(
      message: 'Success',
      status: 'success',
      code: 200,
      data: season,
    );
  }

  @override
  Future<WithdrawResponse> withdrawWeeklyPoints() async {
    final response = await _dio.post(AppConst.leaderboardWithdraw);
    // Backend returns { ok: true, dinarAmount, newWeeklyPoints, newDinarBalance }
    if (response.data['ok'] == true) {
      final withdraw = WithdrawResponseM.fromJson(response.data);
      return WithdrawResponse(
        message: 'Success',
        status: 'success',
        code: 200,
        data: withdraw,
      );
    } else {
      return WithdrawResponse(
        message: response.data['error'] ?? 'Failed to withdraw',
        status: 'error',
        code: response.statusCode ?? 400,
        data: null,
      );
    }
  }

  @override
  Future<LastWeekWinnerResponse> getLastWeekWinner() async {
    final response = await _dio.get(AppConst.leaderboardLastWeekWinner);
    // Backend returns { ok: true, winner: {...}, season: {...} }
    if (response.data['ok'] == true && response.data['winner'] != null) {
      final winner = LastWeekWinnerM.fromJson(response.data['winner']);
      return LastWeekWinnerResponse(
        message: 'Success',
        status: 'success',
        code: 200,
        data: winner,
      );
    } else {
      return LastWeekWinnerResponse(
        message: 'Success',
        status: 'success',
        code: 200,
        data: null,
      );
    }
  }

  @override
  Future<DropSessionResponse> getCurrentDropSession() async {
    final response = await _dio.get(AppConst.dropSession);
    return DropSessionResponse.fromJson(response.data);
  }

  @override
  Future<DropSessionResponse> participateInDrop(ParticipateDropRequest request) async {
    final response = await _dio.post('${AppConst.dropSession}/participate', data: request.toJson());
    return DropSessionResponse.fromJson(response.data);
  }

  @override
  Future<QafalaResponse> getCurrentQafala() async {
    final response = await _dio.get(AppConst.qafala);
    // Transform backend response format { ok: true, qafala: {...}, isActive: true, ... }
    // to standard response format { status: 'success', message: '...', code: 200, data: {...} }
    final responseData = response.data;
    if (responseData is Map<String, dynamic>) {
      if (responseData.containsKey('ok') && responseData['ok'] == true) {
        // Transform the response
        final qafalaData = responseData['qafala'] as Map<String, dynamic>?;
        if (qafalaData != null) {
          // Merge qafala data with root level fields
          final transformedData = {
            ...qafalaData,
            'isActive': responseData['isActive'] ?? false,
            'timeRemaining': responseData['timeRemaining'] ?? 0,
            'timeUntilStart': responseData['timeUntilStart'] ?? 0,
          };
          return QafalaResponse.fromJson({
            'status': 'success',
            'message': 'Qafala retrieved successfully',
            'code': 200,
            'data': transformedData,
          });
        }
        return QafalaResponse.fromJson({
          'status': 'success',
          'message': 'Qafala not available',
          'code': 200,
          'data': null,
        });
      }
    }
    return QafalaResponse.fromJson(responseData);
  }

  @override
  Future<GameStatsResponse> getGameStats() async {
    final response = await _dio.get(AppConst.gameStats);
    return GameStatsResponse.fromJson(response.data);
  }

  @override
  Future<TransactionsResponse> getTransactions() async {
    final response = await _dio.get('${AppConst.wallet}/timeline');
    final data = response.data as Map<String, dynamic>;
    final items = (data['items'] as List<dynamic>? ?? []);
    final transactions = items.map((item) {
      final entry = item as Map<String, dynamic>;
      return TransactionM.fromJson({
        'id': entry['id'] ?? '',
        'type': entry['type'] ?? entry['kind'] ?? '',
        'amount': (entry['amount'] ?? 0).toDouble(),
        'item': entry['title'] ?? entry['note'] ?? entry['type'] ?? '',
        'date': entry['createdAt'] ?? entry['updatedAt'] ?? DateTime.now().toIso8601String(),
        'method': entry['direction'] ?? entry['status'],
      });
    }).toList();
    return TransactionsResponse.fromJson({
      'status': 'success',
      'message': 'Transactions retrieved successfully',
      'code': response.statusCode ?? 200,
      'data': transactions.map((t) => t.toJson()).toList(),
    });
  }

  @override
  Future<TransactionResponse> addTransaction(TransactionRequest request) async {
    final response = await _dio.post(AppConst.transactions, data: request.toJson());
    return TransactionResponse.fromJson(response.data);
  }

  @override
  Future<LevelsResponse> getLevels() async {
    final response = await _dio.get(AppConst.levels);
    return LevelsResponse.fromJson(response.data);
  }

  @override
  Future<DailyLoginResponse> dailyLogin() async {
    final response = await _dio.post(AppConst.dailyLogin);
    return DailyLoginResponse.fromJson(response.data);
  }

  @override
  Future<Map<String, dynamic>> getInventory() async {
    final response = await _dio.get('${AppConst.inventory}/my');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getBarterRecipes() async {
    final response = await _dio.get('${AppConst.barter}/recipes');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getBarterHistory() async {
    final response = await _dio.get('${AppConst.barter}/history');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> previewBarter(BarterPairRequest request) async {
    final response = await _dio.post('${AppConst.barter}/preview', data: request.toJson());
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> confirmBarter(BarterPairRequest request) async {
    final response = await _dio.post('${AppConst.barter}/confirm', data: request.toJson());
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> useBarter(BarterUseRequest request) async {
    final response = await _dio.post('${AppConst.barter}/use', data: request.toJson());
    return response.data as Map<String, dynamic>;
  }
}
