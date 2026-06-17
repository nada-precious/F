import 'package:flutter/material.dart';
import '../models/azkar_model.dart';
import '../services/storage_service.dart';
import '../widgets/app_theme.dart';
import 'main_app_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  String _name = '';
  int _goal = 3;
  late PageController _pageController;

  final List<Map<String, String>> _steps = [
    {
      'title': 'مرحباً بك',
      'subtitle': 'Welcome to Azkar',
      'body': 'Your daily spiritual companion for dhikr, reflection, and inner peace.',
    },
    {
      'title': 'بسم الله',
      'subtitle': 'Set Your Intention',
      'body': 'Tell us your name and how many sessions you want each day.',
    },
    {
      'title': 'جاهز؟',
      'subtitle': 'You\'re Ready',
      'body': 'Begin your journey with the first step of remembrance.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleNext() {
    if (_step < _steps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _step++);
    } else {
      _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    final profile = UserProfile(
      name: _name.trim().isNotEmpty ? _name : 'Beloved',
      dailyGoal: _goal,
      currentStreak: 0,
      bestStreak: 0,
      totalSessions: 0,
      lastSessionDate: DateTime.now(),
    );

    await StorageService.saveUserProfile(profile);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainAppScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0D3527),
              const Color(0xFF0A2318),
              const Color(0xFF050F0A),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Ambient stars
            ...List.generate(18, (i) {
              return Positioned(
                left: MediaQuery.of(context).size.width * ((i * 17 + 5) % 95) / 100,
                top: MediaQuery.of(context).size.height * ((i * 11 + 3) % 55) / 100,
                child: Container(
                  width: i % 3 == 0 ? 2 : 1.5,
                  height: i % 3 == 0 ? 2 : 1.5,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            }),
            // Main content
            Column(
              children: [
                // Crescent moon
                Padding(
                  padding: const EdgeInsets.only(top: 56, bottom: 8),
                  child: SizedBox(
                    width: 96,
                    height: 96,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              center: const Alignment(0.38, 0.38),
                              radius: 0.8,
                              colors: [
                                AppColors.gold,
                                AppColors.gold.withOpacity(0.4),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0D3527),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 4,
                          right: 12,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.gold,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Step dots
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Container(
                          width: i == _step ? 22 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == _step
                                ? AppColors.gold
                                : AppColors.gold.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                // Content
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildStep0(),
                      _buildStep1(),
                      _buildStep2(),
                    ],
                  ),
                ),

                // CTA Button
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 16, 28, 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _handleNext,
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(AppColors.gold),
                        elevation: MaterialStateProperty.all(0),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                      child: Text(
                        _step == _steps.length - 1 ? 'Begin My Journey →' : 'Continue',
                        style: AppTheme.englishTitle(
                          color: AppColors.darkBg,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep0() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _steps[0]['title']!,
            style: AppTheme.arabicTitle(fontSize: 36),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _steps[0]['subtitle']!,
            style: AppTheme.englishTitle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            _steps[0]['body']!,
            style: AppTheme.englishText(color: AppColors.faintText),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _steps[1]['title']!,
            style: AppTheme.arabicTitle(fontSize: 36),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _steps[1]['subtitle']!,
            style: AppTheme.englishTitle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'YOUR NAME',
              style: AppTheme.labelText(),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            onChanged: (value) => _name = value,
            decoration: InputDecoration(
              hintText: 'e.g. Ahmad',
              hintStyle: AppTheme.englishText(color: AppColors.veryFaintText),
              filled: true,
              fillColor: AppColors.withOpacity(Colors.white, 0.07),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: AppColors.gold.withOpacity(0.3),
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            style: AppTheme.englishText(color: AppColors.cream),
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'DAILY GOAL — $_goal session${_goal > 1 ? 's' : ''}',
              style: AppTheme.labelText(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [1, 2, 3, 5, 7].map((n) {
              final selected = _goal == n;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ElevatedButton(
                    onPressed: () => setState(() => _goal = n),
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                        selected ? AppColors.gold : AppColors.withOpacity(Colors.white, 0.07),
                      ),
                      elevation: MaterialStateProperty.all(0),
                      shape: MaterialStateProperty.all(
                        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    child: Text(
                      '$n',
                      style: AppTheme.englishTitle(
                        color: selected ? AppColors.darkBg : AppColors.lightText,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _steps[2]['title']!,
            style: AppTheme.arabicTitle(fontSize: 36),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _steps[2]['subtitle']!,
            style: AppTheme.englishTitle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.07),
              border: Border.all(color: AppColors.gold.withOpacity(0.2)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  'FIRST DHIKR OF THE DAY',
                  style: AppTheme.labelText(
                    color: AppColors.veryFaintText,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'بِسْمِ اللهِ الرَّحْمَنِ الرَّحِيمِ',
                  style: AppTheme.arabicTitle(fontSize: 24),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 12),
                Text(
                  'In the Name of Allah, the Most Gracious, the Most Merciful',
                  style: AppTheme.englishText(
                    color: AppColors.faintText,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
