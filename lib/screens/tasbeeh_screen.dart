import 'package:flutter/material.dart';
import '../widgets/app_theme.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({Key? key}) : super(key: key);

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int _count = 0;
  int _activeDhikr = 0;
  final int _target = 33;

  final List<String> _dhikrList = [
    'سُبْحَانَ اللهِ',
    'الْحَمْدُ لِلَّهِ',
    'اللهُ أَكْبَرُ',
    'لَا إِلَهَ إِلَّا اللهُ',
  ];

  int get _inRound => _count % _target;
  int get _rounds => _count ~/ _target;

  void _handleTap() {
    setState(() => _count++);
  }

  void _reset() {
    setState(() => _count = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tasbeeh',
                    style: AppTheme.englishTitle(fontSize: 22),
                  ),
                  Text(
                    'Digital prayer beads',
                    style: AppTheme.englishText(fontSize: 12, color: AppColors.faintText),
                  ),
                ],
              ),
            ),

            // Dhikr chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_dhikrList.length, (i) {
                    final isActive = _activeDhikr == i;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() {
                          _activeDhikr = i;
                          _count = 0;
                        }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.gold.withOpacity(0.2)
                                : AppColors.panelColor,
                            border: Border.all(
                              color: isActive
                                  ? AppColors.gold.withOpacity(0.45)
                                  : Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _dhikrList[i],
                            style: AppTheme.arabicText(
                              color:
                                  isActive ? AppColors.gold : AppColors.faintText,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Big tap button
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _handleTap,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            center: const Alignment(0.38, 0.38),
                            radius: 0.8,
                            colors: [
                              const Color(0xFF1A4535),
                              const Color(0xFF0A2318),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.gold.withOpacity(0.08),
                              blurRadius: 70,
                              spreadRadius: 10,
                            ),
                          ],
                          border: Border.all(
                            color: AppColors.gold.withOpacity(0.12),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$_inRound',
                              style: AppTheme.englishTitle(
                                color: AppColors.gold,
                                fontSize: 64,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              'tap to count',
                              style: AppTheme.englishText(
                                color: AppColors.veryFaintText,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Milestone dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(11, (i) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: i * 3 < _inRound
                                  ? AppColors.gold
                                  : AppColors.panelColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'milestone every 11',
                      style:
                          AppTheme.englishText(color: AppColors.veryFaintText),
                    ),
                  ],
                ),
              ),
            ),

            // Stats
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: _statCard('Rounds', '$_rounds'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statCard('Target', '$_target',
                        highlight: true),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statCard('Total', '$_count'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: _reset,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.panelColor,
                          border: Border.all(color: AppColors.panelBorderColor),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Reset',
                            style: AppTheme.englishText(
                              color: AppColors.faintText,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, {bool highlight = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.panelColor,
        border: Border.all(color: AppColors.panelBorderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTheme.englishTitle(
              color: highlight ? AppColors.gold : AppColors.cream,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTheme.englishText(
              color: AppColors.faintText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
