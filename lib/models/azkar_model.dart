class Mood {
  final String id;
  final String label;
  final String english;
  final String emoji;

  Mood({
    required this.id,
    required this.label,
    required this.english,
    required this.emoji,
  });
}

class AzkarCategory {
  final String id;
  final String label;
  final String english;
  final String icon;
  final int count;
  final String color;

  AzkarCategory({
    required this.id,
    required this.label,
    required this.english,
    required this.icon,
    required this.count,
    required this.color,
  });
}

class Azkar {
  final String arabic;
  final String translation;
  final int repeat;
  final String source;

  Azkar({
    required this.arabic,
    required this.translation,
    required this.repeat,
    required this.source,
  });
}

class NameOfAllah {
  final int number;
  final String arabic;
  final String transliteration;
  final String english;

  NameOfAllah({
    required this.number,
    required this.arabic,
    required this.transliteration,
    required this.english,
  });
}

class UserProfile {
  final String name;
  final int dailyGoal;
  final int currentStreak;
  final int bestStreak;
  final int totalSessions;
  final DateTime lastSessionDate;

  UserProfile({
    required this.name,
    required this.dailyGoal,
    required this.currentStreak,
    required this.bestStreak,
    required this.totalSessions,
    required this.lastSessionDate,
  });

  UserProfile copyWith({
    String? name,
    int? dailyGoal,
    int? currentStreak,
    int? bestStreak,
    int? totalSessions,
    DateTime? lastSessionDate,
  }) {
    return UserProfile(
      name: name ?? this.name,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      totalSessions: totalSessions ?? this.totalSessions,
      lastSessionDate: lastSessionDate ?? this.lastSessionDate,
    );
  }
}

class AppStatistics {
  final int currentStreak;
  final int bestStreak;
  final int totalSessions;
  final List<int> heatmapData;

  AppStatistics({
    required this.currentStreak,
    required this.bestStreak,
    required this.totalSessions,
    required this.heatmapData,
  });

  factory AppStatistics.initial() {
    return AppStatistics(
      currentStreak: 0,
      bestStreak: 0,
      totalSessions: 0,
      heatmapData: List.generate(84, (i) {
        final seed = (i * 7 + 13) % 17;
        return seed < 5 ? 0 : seed < 9 ? 1 : seed < 13 ? 2 : seed < 16 ? 3 : 4;
      }),
    );
  }
}
