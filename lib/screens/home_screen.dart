import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../models/azkar_model.dart';
import '../services/storage_service.dart';
import '../widgets/app_theme.dart';
import 'categories_screen.dart';
import 'names_of_allah_screen.dart';
import 'tasbeeh_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserProfile? _profile;
  String? _selectedMood;
  bool _ramadanMode = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await StorageService.getUserProfile();
    setState(() => _profile = profile);
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'صباح الخير';
    if (hour < 17) return 'طاب نهارك';
    return 'مساء الخير';
  }

  String _getGreetingEnglish() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'GOOD MORNING';
    if (hour < 17) return 'GOOD AFTERNOON';
    return 'GOOD EVENING';
  }

  @override
  Widget build(BuildContext context) {
    if (_profile == null) {
      return const Scaffold(
        backgroundColor: AppColors.darkBg,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D3527), Color(0xFF0A2318)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with greeting and streak
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getGreetingEnglish(),
                            style: AppTheme.labelText(),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _profile!.name,
                            style: AppTheme.englishTitle(fontSize: 20),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getGreeting(),
                            style: AppTheme.arabicTitle(fontSize: 24),
                            textDirection: TextDirection.rtl,
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.fireOrange.withOpacity(0.1),
                          border: Border.all(color: AppColors.fireOrange.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 18)),
                            const SizedBox(height: 4),
                            Text(
                              '${_profile!.currentStreak}',
                              style: AppTheme.englishTitle(fontSize: 18, color: AppColors.cream),
                            ),
                            Text(
                              'streak',
                              style: AppTheme.englishText(fontSize: 10, color: AppColors.faintText),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Mood selector
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'HOW DO YOU FEEL TODAY?',
                        style: AppTheme.labelText(),
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: AppData.moods.map((mood) {
                            final isSelected = _selectedMood == mood.id;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () => setState(
                                  () => _selectedMood = isSelected ? null : mood.id,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.gold.withOpacity(0.18)
                                        : AppColors.panelColor,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.gold.withOpacity(0.5)
                                          : Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(mood.emoji, style: const TextStyle(fontSize: 18)),
                                      const SizedBox(height: 4),
                                      Text(
                                        mood.label,
                                        style: AppTheme.arabicText(
                                          color: isSelected
                                              ? AppColors.gold
                                              : AppColors.faintText,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      if (_selectedMood != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '✦ Showing azkar for your ${AppData.moods.firstWhere((m) => m.id == _selectedMood).english} mood',
                            style: AppTheme.englishText(color: AppColors.faintText, fontSize: 11),
                          ),
                        ),
                    ],
                  ),
                ),

                // Today's Path
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'TODAY\'S PATH',
                            style: AppTheme.labelText(),
                          ),
                          Text(
                            '2 of 3',
                            style: AppTheme.englishText(color: AppColors.gold, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildPathItem('Morning Azkar', 'أذكار الصباح', true, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CategoriesScreen()));
                      }),
                      const SizedBox(height: 8),
                      _buildPathItem('Tasbeeh (33×)', 'تسبيح', true, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const TasbeehScreen()));
                      }),
                      const SizedBox(height: 8),
                      _buildPathItem('Evening Azkar', 'أذكار المساء', false, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CategoriesScreen()));
                      }),
                    ],
                  ),
                ),

                // Quick Access
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'QUICK ACCESS',
                        style: AppTheme.labelText(),
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildQuickCard(
                            'Focus Mode',
                            'Distraction-free',
                            '🧘',
                            Colors.teal,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const TasbeehScreen()),
                              );
                            },
                          ),
                          _buildQuickCard(
                            '99 Names',
                            'Asmaul Husna',
                            '✦',
                            AppColors.gold,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const NamesOfAllahScreen()),
                              );
                            },
                          ),
                          _buildQuickCard(
                            'Azkar',
                            'All categories',
                            '📿',
                            Colors.purple,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                              );
                            },
                          ),
                          _buildQuickCard('Streaks', 'Your progress', '🔥', AppColors.fireOrange),
                        ],
                      ),
                    ],
                  ),
                ),

                // Ramadan toggle
                GestureDetector(
                  onTap: () => setState(() => _ramadanMode = !_ramadanMode),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _ramadanMode
                          ? AppColors.gold.withOpacity(0.12)
                          : AppColors.panelColor,
                      border: Border.all(
                        color: _ramadanMode
                            ? AppColors.gold.withOpacity(0.3)
                            : Colors.white.withOpacity(0.06),
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Text('🌙', style: TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ramadan Mode',
                                style: AppTheme.englishText(
                                  color: _ramadanMode ? AppColors.gold : AppColors.cream,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                _ramadanMode
                                    ? 'Special Ramadan azkar enabled'
                                    : 'Enable for Ramadan azkar & times',
                                style: AppTheme.englishText(
                                  color: AppColors.faintText,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 48,
                          height: 24,
                          decoration: BoxDecoration(
                            color: _ramadanMode ? AppColors.gold : Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: _ramadanMode ? 24 : 2,
                                top: 2,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: _ramadanMode
                                        ? AppColors.darkBg
                                        : Colors.white.withOpacity(0.4),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPathItem(String label, String arabic, bool done, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: done ? AppColors.gold.withOpacity(0.07) : AppColors.panelColor,
          border: Border.all(
            color: done ? AppColors.gold.withOpacity(0.18) : AppColors.panelBorderColor,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: done ? AppColors.gold.withOpacity(0.18) : Colors.white.withOpacity(0.07),
                shape: BoxShape.circle,
              ),
              child: done
                  ? const Icon(Icons.check_circle, size: 16, color: AppColors.gold)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTheme.englishText(
                      color: done ? AppColors.faintText : AppColors.cream,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              arabic,
              style: AppTheme.arabicText(
                color: done ? AppColors.gold.withOpacity(0.5) : AppColors.gold,
                fontSize: 14,
              ),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCard(String label, String subtitle, String emoji, Color accentColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              accentColor.withOpacity(0.15),
              accentColor.withOpacity(0.05),
            ],
          ),
          border: Border.all(color: accentColor.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 20)),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTheme.englishTitle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTheme.englishText(color: AppColors.faintText, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
