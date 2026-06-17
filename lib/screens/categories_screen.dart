import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../widgets/app_theme.dart';
import 'reading_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? _selectedMood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.panelColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back, size: 16, color: AppColors.cream),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Azkar Categories',
                          style: AppTheme.englishTitle(fontSize: 18),
                        ),
                        Text(
                          'أذكار',
                          style: AppTheme.arabicText(fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Mood filter
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FILTER BY FEELING', style: AppTheme.labelText()),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: AppData.moods.map((mood) {
                        final isSelected = _selectedMood == mood.id;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => setState(() =>
                                _selectedMood = isSelected ? null : mood.id),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.gold.withOpacity(0.18)
                                    : AppColors.panelColor,
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.gold.withOpacity(0.45)
                                      : Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Text(mood.emoji),
                                  const SizedBox(width: 6),
                                  Text(
                                    mood.english,
                                    style: AppTheme.englishText(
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
                ],
              ),
              const SizedBox(height: 20),

              // Categories list
              Column(
                children: AppData.azkarCategories.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ReadingScreen(category: cat),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.panelColor,
                          border: Border.all(color: AppColors.panelBorderColor),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Color(int.parse('0xFF${cat.color.substring(1)}')).withOpacity(0.18),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(cat.icon, style: const TextStyle(fontSize: 24)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat.english,
                                    style: AppTheme.englishText(fontSize: 13, fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    cat.label,
                                    style: AppTheme.arabicText(
                                      color: Color(int.parse('0xFF${cat.color.substring(1)}')),
                                      fontSize: 14,
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Color(int.parse('0xFF${cat.color.substring(1)}')).withOpacity(0.18),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${cat.count}',
                                style: AppTheme.englishText(
                                  color: Color(int.parse('0xFF${cat.color.substring(1)}')),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
