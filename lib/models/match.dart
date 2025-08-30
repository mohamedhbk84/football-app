class Match {
  final int id;
  final String homeTeam;
  final String awayTeam;
  final String status;
  final String? time;
  final String? score;

  Match({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.status,
    this.time,
    this.score,
  });

  factory Match.fromApi(Map<String, dynamic> json) {
    final fixture = json['fixture'] ?? {};
    final teams = json['teams'] ?? {};
    final goals = json['goals'] ?? {};
    return Match(
      id: fixture['id'] ?? 0,
      homeTeam: teams['home']?['name'] ?? 'Home',
      awayTeam: teams['away']?['name'] ?? 'Away',
      status: fixture['status']?['short'] ?? 'NS',
      time: fixture['date'],
      score: (goals['home'] != null && goals['away'] != null)
          ? '${goals['home']} - ${goals['away']}'
          : null,
    );
  }
}
