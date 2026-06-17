class ZikrSession {
  final String itemId;
  final int count;
  final DateTime timestamp;

  ZikrSession({required this.itemId, required this.count, required this.timestamp});

  Map<String, dynamic> toMap() {
    return {
      'itemId': itemId,
      'count': count,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ZikrSession.fromMap(Map<String, dynamic> map) {
    return ZikrSession(
      itemId: map['itemId'] as String? ?? 'default',
      count: map['count'] as int? ?? 0,
      timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
