import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../models/azkar_model.dart';
import '../services/storage_service.dart';
import '../widgets/app_theme.dart';

class ReadingScreen extends StatefulWidget {
  final AzkarCategory category;

  const ReadingScreen({Key? key, required this.category}) : super(key: key);

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  late List<Azkar> _azkarList;
  int _currentIndex = 0;
  int _repeatCount = 0;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _loadAzkar();
  }

  void _loadAzkar() {
    _azkarList = widget.category.id == 'morning'
        ? AppData.morningAzkar
        : widget.category.id == 'evening'
            ? AppData.eveningAzkar
            : AppData.morningAzkar;
  }

  Future<void> _handleAction() async {
    final current = _azkarList[_currentIndex];
    if (_repeatCount < current.repeat) {
      setState(() => _repeatCount++);
    } else if (_currentIndex < _azkarList.length - 1) {
      setState(() {
        _currentIndex++;
        _repeatCount = 0;
      });
    } else {
      await _completeSession();
    }
  }

  Future<void> _completeSession() async {
    await StorageService.recordSessionCompletion();
    setState(() => _completed = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_completed) {
      return _buildCompletedScreen();
    }

    final current = _azkarList[_currentIndex];
    final done = _repeatCount >= current.repeat;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.category.english,
                          style: AppTheme.englishText(fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${_currentIndex + 1} of ${_azkarList.length}',
                          style: AppTheme.englishText(fontSize: 11, color: AppColors.faintText),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Progress dots
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: List.generate(_azkarList.length, (i) {
                  return Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: i <= _currentIndex ? AppColors.gold : AppColors.panelColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),

            // Arabic text
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.panelColor,
                        border: Border.all(color: AppColors.panelBorderColor),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          Text(
                            current.arabic,
                            style: AppTheme.arabicTitle(fontSize: 24),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      current.translation,
                      style: AppTheme.englishText(
                        color: AppColors.faintText,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Source: ${current.source}',
                      style: AppTheme.englishText(
                        color: AppColors.veryFaintText,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Repeat tracker
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ...List.generate(
                          current.repeat > 10 ? 10 : current.repeat,
                          (i) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: i < _repeatCount ? AppColors.gold : AppColors.panelColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                        if (current.repeat > 10) ...[
                          const SizedBox(width: 8),
                          Text(
                            '×${current.repeat}',
                            style: AppTheme.englishText(
                              color: AppColors.faintText,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '$_repeatCount/${current.repeat}',
                      style: AppTheme.englishText(
                        color: AppColors.faintText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Action button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _handleAction,
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(
                      done ? AppColors.gold : AppColors.gold.withOpacity(0.1),
                    ),
                    elevation: MaterialStateProperty.all(0),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  child: Text(
                    done
                        ? _currentIndex < _azkarList.length - 1
                            ? 'Next Dhikr →'
                            : 'Complete ✓'
                        : 'Recite (${_repeatCount}/${current.repeat})',
                    style: AppTheme.englishTitle(
                      color: done ? AppColors.darkBg : AppColors.gold,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedScreen() {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.12),
                border: Border.all(color: AppColors.gold.withOpacity(0.4), width: 2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text('✦', style: AppTheme.arabicTitle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: 24),
            Text('أحسنت!', style: AppTheme.arabicTitle(fontSize: 36)),
            const SizedBox(height: 8),
            Text('Masha Allah!', style: AppTheme.englishTitle(fontSize: 20)),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'You have completed the ${widget.category.english}. May Allah accept it from you.',
                style: AppTheme.englishText(color: AppColors.faintText),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.gold,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: Text(
                'Back to Categories',
                style: AppTheme.englishTitle(
                  color: AppColors.darkBg,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
