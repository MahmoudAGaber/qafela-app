import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_const.dart';
import '../domain/models/model.dart';

class AppPrefs {
  static const String _tokenKey = 'token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _userDataKey = 'user_data';
  static const String _localeKey = 'locale';
  static const String _isFirstTimeKey = 'is_first_time';
  static const String _themeKey = 'theme';
  static const String _lastDailyLoginShownKey = 'last_daily_login_shown';

  late SharedPreferences _sharedPreferences;

  Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  // Token Management
  Future<void> setToken(String token) async {
    await _sharedPreferences.setString(_tokenKey, token);
  }

  Future<void> setRefreshToken(String refreshToken) async {
    await _sharedPreferences.setString(_refreshTokenKey, refreshToken);
  }

  String? getRefreshToken() {
    return _sharedPreferences.getString(_refreshTokenKey);
  }

  //setCountry
  Future<bool> saveCountry(String code) async {
    return await _sharedPreferences.setString(AppConst.countryKey, code);
  }

  String? getToken() {
    return _sharedPreferences.getString(_tokenKey);
  }

  Future<void> removeToken() async {
    await _sharedPreferences.remove(_tokenKey);
  }

  Future<void> removeRefreshToken() async {
    await _sharedPreferences.remove(_refreshTokenKey);
  }

  // User ID Management
  Future<void> setUserId(String userId) async {
    await _sharedPreferences.setString(_userIdKey, userId);
  }

  String? getUserId() {
    return _sharedPreferences.getString(_userIdKey);
  }

  // User Data Management
  Future<void> setUserData(Map<String, dynamic> userData) async {
    await _sharedPreferences.setString(_userDataKey, jsonEncode(userData));
  }

  UserM? getUserData() {
    try {
      final userDataString = _sharedPreferences.getString(_userDataKey);
      if (userDataString != null) {
        final map = jsonDecode(userDataString) as Map<String, dynamic>;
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
    } catch (e) {
      // Error parsing user data
      return null;
    }

    return null;
  }

  // Save User Info (for domain model)
  Future<void> saveUserInfo(UserM user) async {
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
    await _sharedPreferences.setString(_userDataKey, jsonEncode(map));
  }

  // Get User Token
  String? getUserToken() {
    return getToken();
  }

  // Locale Management
  Future<void> setLocale(String locale) async {
    await _sharedPreferences.setString(_localeKey, locale);
  }

  String getLocale() {
    return _sharedPreferences.getString(_localeKey) ?? 'ar';
  }

  // First Time App Launch
  Future<void> setFirstTime(bool isFirstTime) async {
    await _sharedPreferences.setBool(_isFirstTimeKey, isFirstTime);
  }

  bool isFirstTime() {
    return _sharedPreferences.getBool(_isFirstTimeKey) ?? true;
  }

  // Theme Management
  Future<void> setTheme(String theme) async {
    await _sharedPreferences.setString(_themeKey, theme);
  }

  String getTheme() {
    return _sharedPreferences.getString(_themeKey) ?? 'dark';
  }

  // Clear All Data
  Future<void> clearAll() async {
    await _sharedPreferences.clear();
  }

  // Clear User Data (for account deletion)
  Future<void> clearUserData() async {
    await _sharedPreferences.remove(_tokenKey);
    await _sharedPreferences.remove(_refreshTokenKey);
    await _sharedPreferences.remove(_userIdKey);
    await _sharedPreferences.remove(_userDataKey);

  }

  // Check if user is logged in
  bool isLoggedIn() {
    return getToken() != null && getToken()!.isNotEmpty;
  }


  // Get User Email
  String? getUserEmail() {
    final userData = getUserData();
    return userData?.email;
  }

  // Daily Login Tracking
  Future<void> setLastDailyLoginShownDate(String date) async {
    await _sharedPreferences.setString(_lastDailyLoginShownKey, date);
  }

  String? getLastDailyLoginShownDate() {
    return _sharedPreferences.getString(_lastDailyLoginShownKey);
  }

}