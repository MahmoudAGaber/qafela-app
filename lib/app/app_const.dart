class AppConst {
  // API Configuration
  // Use compile-time env overrides when building:
  // `flutter run --dart-define=API_BASE_URL=https://api.qafela.taahad.com`
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.qafela.taahad.com',
  );
  static const String apiVersion = '/api';

  // Web dashboard URL (optional; useful if you open the admin dashboard in a WebView)
  static const String dashboardUrl = String.fromEnvironment(
    'DASHBOARD_URL',
    defaultValue: 'https://qafela.taahad.com',
  );
  
  // App Configuration
  static const String appName = 'Qafela';
  static const String appVersion = '1.0.0';
  
  // Timeouts
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Pagination
  static const int pageSize = 20;
  
  // Cache
  static const int cacheTimeout = 300; // 5 minutes
  
  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];

  // Game Configuration
  static const int dropSessionDuration = 3600; // 1 hour in seconds
  static const int maxDropItems = 10;
  static const int pointsPerDrop = 100;
  static const int maxLeaderboardEntries = 100;

  // API Endpoints
  static const String baseApiUrl = '$baseUrl$apiVersion'; // Use baseUrl + apiVersion for all endpoints
  // Server base URL (for assets/images). Defaults to API_BASE_URL.
  static const String baseServerUrl = String.fromEnvironment(
    'ASSETS_BASE_URL',
    defaultValue: baseUrl,
  );
  static const String register = '$baseApiUrl/users/register';
  static const String login = '$baseApiUrl/users/login';
  static const String user = '$baseUrl$apiVersion/user';
  static const String userMe = '$baseApiUrl/users/me';
  static const String updateUser = '$baseApiUrl/users/me';
  static const String dailyLogin = '$baseApiUrl/users/daily-login';
  static const String levels = '$baseApiUrl/levels';
  static const String wallet = '$baseUrl$apiVersion/wallet';
  static const String dropItems = '$baseUrl$apiVersion/drop-items';
  static const String drops = '$baseApiUrl/drops';
  static const String inventory = '$baseApiUrl/inventory';
  static const String barter = '$baseApiUrl/barter';
  static const String leaderboard = '$baseUrl$apiVersion/leaderboard';
  // Weekly leaderboard endpoints
  static const String leaderboardWeekly = '$baseApiUrl/leaderboard/weekly';
  static const String leaderboardWeeklyMe = '$baseApiUrl/leaderboard/weekly/me';
  static const String leaderboardSeason = '$baseApiUrl/leaderboard/season';
  static const String leaderboardWithdraw = '$baseApiUrl/leaderboard/withdraw';
  static const String leaderboardLastWeekWinner = '$baseApiUrl/leaderboard/last-week-winner';
  static const String dropSession = '$baseUrl$apiVersion/drop-session';
  static const String qafala = '$baseApiUrl/qafalas/current';
  static const String gameStats = '$baseUrl$apiVersion/game-stats';
  static const String transactions = '$baseUrl$apiVersion/transactions';

  // Keys
  static String countryKey = 'country_key';
  static String userKey = 'user_key';
  static String walletKey = 'wallet_key';
  static String leaderboardKey = 'leaderboard_key';
  static String dropItemsKey = 'drop_items_key';
} 
