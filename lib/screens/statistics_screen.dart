import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../services/storage_service.dart';
import '../models/azkar_model.dart';
import '../widgets/app_theme.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({Key? key}) : super(key: key);

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  late Future<AppStatistics> _statsFuture;

  @override
  void initState() {
    super.initState();
    _statsFuture = StorageService.getStatistics();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: FutureBuilder<AppStatistics>(
          future: _statsFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final stats = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Statistics',
                          style: AppTheme.englishTitle(fontSize: 22),
                        ),
                        Text(
                          'Your spiritual journey',
                          style: AppTheme.englishText(
                            fontSize: 12,
                            color: AppColors.faintText,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Stat cards
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Row(
                      children: [
                        _statCard('Current Streak', '${stats.currentStreak}', 'days', '🔥'),
                        const SizedBox(width: 12),
                        _statCard('Best Streak', '${stats.bestStreak}', 'days', '✦'),
                        const SizedBox(width: 12),
                        _statCard('Sessions', '${stats.totalSessions}', 'total', '📿'),
                      ],
                    ),
                  ),

                  // Heatmap
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CONSISTENCY MAP — 12 WEEKS',
                          style: AppTheme.labelText(),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.panelColor,
                            border: Border.all(color: AppColors.panelBorderColor),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              GridView.count(
                                crossAxisCount: 12,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                mainAxisSpacing: 6,
                                crossAxisSpacing: 6,
                                children: List.generate(84, (i) {
                                  final level = stats.heatmapData[i];
                                  final colors = [
                                    const Color(0xFF0D3527),
                                    AppColors.gold.withOpacity(0.18),
                                    AppColors.gold.withOpacity(0.38),
                                    AppColors.gold.withOpacity(0.65),
                                    AppColors.gold,
                                  ];
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: colors[level],
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '12w ago',
                                    style: AppTheme.englishText(
                                      fontSize: 10,
                                      color: AppColors.veryFaintText,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'Less',
                                        style: AppTheme.englishText(
                                          fontSize: 10,
                                          color: AppColors.veryFaintText,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      ...[
                                        const Color(0xFF0D3527),
                                        AppColors.gold.withOpacity(0.18),
                                        AppColors.gold.withOpacity(0.38),
                                        AppColors.gold.withOpacity(0.65),
                                        AppColors.gold,
                                      ].map((c) => Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 2),
                                            child: Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: c,
                                                borderRadius:
                                                    BorderRadius.circular(2),
                                              ),
                                            ),
                                          )),
                                      const SizedBox(width: 4),
                                      Text(
                                        'More',
                                        style: AppTheme.englishText(
                                          fontSize: 10,
                                          color: AppColors.veryFaintText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Today',
                                    style: AppTheme.englishText(
                                      fontSize: 10,
                                      color: AppColors.veryFaintText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Milestones
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MILESTONES',
                          style: AppTheme.labelText(),
                        ),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _milestoneBadge('7 Days', '🌱', 'First week',
                                  stats.currentStreak >= 7),
                              const SizedBox(width: 12),
                              _milestoneBadge('14 Days', '🌿', 'Two weeks',
                                  stats.currentStreak >= 14),
                              const SizedBox(width: 12),
                              _milestoneBadge('30 Days', '🌳', 'One month',
                                  stats.currentStreak >= 30),
                              const SizedBox(width: 12),
                              _milestoneBadge('100 Days', '⭐', 'Century',
                                  stats.currentStreak >= 100),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Weekly breakdown
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'THIS WEEK',
                        style: AppTheme.labelText(),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.panelColor,
                          border: Border.all(color: AppColors.panelBorderColor),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SizedBox(
                          height: 100,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: List.generate(7, (i) {
                              final heights = [60, 85, 40, 100, 75, 90, 55];
                              final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                              final isToday = i == 3;
                              return Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 12,
                                      decoration: BoxDecoration(
                                        color: isToday
                                            ? AppColors.gold
                                            : AppColors.gold.withOpacity(0.25),
                                        borderRadius:
                                            BorderRadius.circular(3),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    height: 20,
                                    child: Text(
                                      days[i],
                                      style: AppTheme.englishText(
                                        color: isToday
                                            ? AppColors.gold
                                            : AppColors.veryFaintText,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, String unit, String emoji) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.panelColor,
          border: Border.all(color: AppColors.panelBorderColor),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(
              value,
              style: AppTheme.englishTitle(
                color: AppColors.gold,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              unit,
              style: AppTheme.englishText(
                fontSize: 10,
                color: AppColors.faintText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _milestoneBadge(
      String label, String icon, String sub, bool earned) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: earned ? AppColors.gold.withOpacity(0.1) : AppColors.panelColor,
        border: Border.all(
          color: earned
              ? AppColors.gold.withOpacity(0.3)
              : AppColors.panelBorderColor,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTheme.englishText(
              color: earned ? AppColors.gold : AppColors.faintText,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            sub,
            style: AppTheme.englishText(
              color: AppColors.veryFaintText,
              fontSize: 10,
            ),
          ),
          if (earned) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Earned',
                style: AppTheme.englishText(
                  color: AppColors.gold,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
