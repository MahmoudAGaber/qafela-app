class LeaderboardEntry {
  final int rank;
  final String userId; // User ID for matching
  final String username; // Display name (fullName or username)
  final int points;
  final String? avatar;

  LeaderboardEntry({
    required this.rank,
    required this.userId,
    required this.username,
    required this.points,
    this.avatar,
  });

  factory LeaderboardEntry.fromMap(Map<String, Object> map) {
    return LeaderboardEntry(
      rank: map["rank"] as int,
      userId: map["userId"] as String? ?? '',
      username: map["username"] as String,
      points: map["points"] as int,
      avatar: map["avatar"] as String?,
    );
  }
}
