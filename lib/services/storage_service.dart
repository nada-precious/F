import 'package:hive/hive.dart';
import '../models/azkar_model.dart';
import '../models/zikr_session.dart';

class StorageService {
  static const String settingsBox = 'settings';
  static const String profileBox = 'profile';
  static const String statsBox = 'statistics';

  static Future<void> initialize() async {
    await Hive.openBox(settingsBox);
    await Hive.openBox(profileBox);
    await Hive.openBox(statsBox);
  }

  // User Profile Management
  static Future<void> saveUserProfile(UserProfile profile) async {
    final box = Hive.box(profileBox);
    await box.put('name', profile.name);
    await box.put('dailyGoal', profile.dailyGoal);
    await box.put('currentStreak', profile.currentStreak);
    await box.put('bestStreak', profile.bestStreak);
    await box.put('totalSessions', profile.totalSessions);
    await box.put('lastSessionDate', profile.lastSessionDate.toIso8601String());
  }

  static Future<UserProfile?> getUserProfile() async {
    final box = Hive.box(profileBox);
    final name = box.get('name');
    if (name == null) return null;

    return UserProfile(
      name: name,
      dailyGoal: box.get('dailyGoal', defaultValue: 3),
      currentStreak: box.get('currentStreak', defaultValue: 0),
      bestStreak: box.get('bestStreak', defaultValue: 0),
      totalSessions: box.get('totalSessions', defaultValue: 0),
      lastSessionDate: DateTime.parse(
        box.get('lastSessionDate', defaultValue: DateTime.now().toIso8601String()),
      ),
    );
  }

  // Settings
  static Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box(settingsBox);
    await box.put(key, value);
  }

  static Future<dynamic> readSetting(String key, {dynamic defaultValue}) async {
    final box = Hive.box(settingsBox);
    return box.get(key, defaultValue: defaultValue);
  }

  // Check if first launch
  static Future<bool> isFirstLaunch() async {
    final profile = await getUserProfile();
    return profile == null;
  }

  // Statistics
  static Future<void> saveStatistics(AppStatistics stats) async {
    final box = Hive.box(statsBox);
    await box.put('currentStreak', stats.currentStreak);
    await box.put('bestStreak', stats.bestStreak);
    await box.put('totalSessions', stats.totalSessions);
    await box.put('heatmapData', stats.heatmapData);
  }

  static Future<AppStatistics> getStatistics() async {
    final box = Hive.box(statsBox);
    return AppStatistics(
      currentStreak: box.get('currentStreak', defaultValue: 0),
      bestStreak: box.get('bestStreak', defaultValue: 0),
      totalSessions: box.get('totalSessions', defaultValue: 0),
      heatmapData: List<int>.from(
        box.get('heatmapData', defaultValue: List.generate(84, (i) {
          final seed = (i * 7 + 13) % 17;
          return seed < 5 ? 0 : seed < 9 ? 1 : seed < 13 ? 2 : seed < 16 ? 3 : 4;
        })),
      ),
    );
  }

  static Future<List<ZikrSession>> readSessions() async {
    final box = Hive.box(statsBox);
    final raw = box.get('history', defaultValue: <Map<String, dynamic>>[]);
    return List<Map<String, dynamic>>.from(raw)
        .map((map) => ZikrSession.fromMap(Map<String, dynamic>.from(map)))
        .toList();
  }

  static Future<Map<String, int>> readAllZikr() async {
    final box = Hive.box(statsBox);
    final raw = box.get('counts', defaultValue: <String, int>{});
    return Map<String, int>.from(raw);
  }

  static Future<void> saveZikrCounts(Map<String, int> counts) async {
    final box = Hive.box(statsBox);
    await box.put('counts', counts);
  }

  static Future<void> recordSessionCompletion() async {
    final stats = await getStatistics();
    final updatedStats = AppStatistics(
      currentStreak: stats.currentStreak + 1,
      bestStreak: stats.currentStreak + 1 > stats.bestStreak
          ? stats.currentStreak + 1
          : stats.bestStreak,
      totalSessions: stats.totalSessions + 1,
      heatmapData: stats.heatmapData,
    );
    await saveStatistics(updatedStats);

    final profile = await getUserProfile();
    if (profile != null) {
      final today = DateTime.now();
      final yesterday = today.subtract(const Duration(days: 1));
      final bool isSameDay = _isSameDate(profile.lastSessionDate, today);
      final bool isYesterday = _isSameDate(profile.lastSessionDate, yesterday);
      final currentStreak = isSameDay
          ? profile.currentStreak
          : isYesterday
              ? profile.currentStreak + 1
              : 1;
      final bestStreak = currentStreak > profile.bestStreak
          ? currentStreak
          : profile.bestStreak;
      final updatedProfile = profile.copyWith(
        currentStreak: currentStreak,
        bestStreak: bestStreak,
        totalSessions: profile.totalSessions + 1,
        lastSessionDate: today,
      );
      await saveUserProfile(updatedProfile);
    }
  }

  static bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  // Clear all data
  static Future<void> clearAllData() async {
    await Hive.box(settingsBox).clear();
    await Hive.box(profileBox).clear();
    await Hive.box(statsBox).clear();
  }
}

