class Room {
  final String id;
  final String title;
  final int listeners;
  final bool live;

  Room({
    required this.id,
    required this.title,
    required this.listeners,
    required this.live,
  });

  factory Room.fromJson(String id, Map<String, dynamic> json) {
    return Room(
      id: id,
      title: json['title'] ?? '',
      listeners: json['listeners'] ?? 0,
      live: json['live'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "listeners": listeners,
      "live": live,
    };
  }
}
