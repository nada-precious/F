import 'package:flutter/material.dart';
import '../widgets/app_theme.dart';
import 'home_screen.dart';
import 'categories_screen.dart';
import 'tasbeeh_screen.dart';
import 'statistics_screen.dart';
import 'settings_screen.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({Key? key}) : super(key: key);

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    CategoriesScreen(),
    TasbeehScreen(),
    StatisticsScreen(),
    SettingsScreen(),
  ];

  final List<String> _labels = ['Home', 'Azkar', 'Tasbeeh', 'Stats', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Colors.white.withOpacity(0.06),
            ),
          ),
          color: AppColors.darkBg,
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) {
                final isActive = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildNavIcon(index),
                        const SizedBox(height: 4),
                        Text(
                          _labels[index],
                          style: AppTheme.englishText(
                            color: isActive ? AppColors.gold : AppColors.veryFaintText,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (isActive)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                color: AppColors.gold,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(int index) {
    const size = 20.0;
    const color = AppColors.gold;
    final inactiveColor = AppColors.gold.withOpacity(0.3);

    switch (index) {
      case 0:
        return Icon(Icons.nights_stay, size: size, color: _selectedIndex == index ? color : inactiveColor);
      case 1:
        return Icon(Icons.book, size: size, color: _selectedIndex == index ? color : inactiveColor);
      case 2:
        return Text(
          '📿',
          style: TextStyle(fontSize: size),
        );
      case 3:
        return Icon(Icons.bar_chart, size: size, color: _selectedIndex == index ? color : inactiveColor);
      case 4:
        return Icon(Icons.settings, size: size, color: _selectedIndex == index ? color : inactiveColor);
      default:
        return const SizedBox();
    }
  }
}
