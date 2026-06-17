import 'package:flutter/material.dart';
import '../models/azkar_model.dart';
import '../services/storage_service.dart';
import '../widgets/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late Future<UserProfile?> _profileFuture;
  bool _notifications = true;
  bool _showArabic = true;
  bool _haptic = true;

  @override
  void initState() {
    super.initState();
    _profileFuture = StorageService.getUserProfile();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final notif = await StorageService.readSetting('notifications', defaultValue: true);
    final arabic = await StorageService.readSetting('showArabic', defaultValue: true);
    final haptic = await StorageService.readSetting('haptic', defaultValue: true);

    setState(() {
      _notifications = notif;
      _showArabic = arabic;
      _haptic = haptic;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: FutureBuilder<UserProfile?>(
          future: _profileFuture,
          builder: (context, snapshot) {
            final profile = snapshot.data;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'Settings',
                      style: AppTheme.englishTitle(fontSize: 22),
                    ),
                  ),

                  // Profile card
                  if (profile != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withOpacity(0.07),
                          border: Border.all(color: AppColors.gold.withOpacity(0.18)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: AppColors.gold.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Text('🌿', style: TextStyle(fontSize: 24)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.name,
                                    style: AppTheme.englishTitle(fontSize: 16),
                                  ),
                                  Text(
                                    '${profile.currentStreak}-day streak · ${profile.totalSessions} sessions',
                                    style: AppTheme.englishText(
                                      fontSize: 11,
                                      color: AppColors.faintText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // Settings section
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [
                        _buildSettingToggle(
                          'Daily Reminders',
                          'Morning & evening notifications',
                          _notifications,
                          (value) {
                            setState(() => _notifications = value);
                            StorageService.saveSetting('notifications', value);
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildSettingToggle(
                          'Show Arabic Text',
                          'Display original Arabic',
                          _showArabic,
                          (value) {
                            setState(() => _showArabic = value);
                            StorageService.saveSetting('showArabic', value);
                          },
                        ),
                        const SizedBox(height: 12),
                        _buildSettingToggle(
                          'Dark Mode',
                          'Always on for spiritual atmosphere',
                          true,
                          (_) {},
                        ),
                        const SizedBox(height: 12),
                        _buildSettingToggle(
                          'Haptic Feedback',
                          'Vibrate on tasbeeh tap',
                          _haptic,
                          (value) {
                            setState(() => _haptic = value);
                            StorageService.saveSetting('haptic', value);
                          },
                        ),
                      ],
                    ),
                  ),

                  // About section
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.panelColor,
                        border: Border.all(color: AppColors.panelBorderColor),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'أذكار',
                            style: AppTheme.arabicTitle(fontSize: 32),
                          ),
                          Text(
                            'Azkar App v1.0',
                            style: AppTheme.englishTitle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'A spiritual companion for daily dhikr',
                            style: AppTheme.englishText(
                              fontSize: 12,
                              color: AppColors.faintText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Help section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'HELP',
                        style: AppTheme.labelText(),
                      ),
                      const SizedBox(height: 12),
                      _buildHelpItem('Privacy Policy', () {}),
                      const SizedBox(height: 12),
                      _buildHelpItem('Terms of Service', () {}),
                      const SizedBox(height: 12),
                      _buildHelpItem('Contact Us', () {}),
                      const SizedBox(height: 12),
                      _buildHelpItem('About', () {}),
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

  Widget _buildSettingToggle(
    String label,
    String description,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.panelColor,
        border: Border.all(color: AppColors.panelBorderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTheme.englishText(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppTheme.englishText(
                    fontSize: 11,
                    color: AppColors.faintText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 48,
            height: 24,
            child: Toggle(
              value: value,
              onChange: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.panelColor,
          border: Border.all(color: AppColors.panelBorderColor),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTheme.englishText(fontSize: 14),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.gold),
          ],
        ),
      ),
    );
  }
}

class Toggle extends StatelessWidget {
  final bool value;
  final Function(bool) onChange;

  const Toggle({Key? key, required this.value, required this.onChange})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChange(!value),
      child: Container(
        width: 48,
        height: 24,
        decoration: BoxDecoration(
          color: value ? AppColors.gold : AppColors.panelColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value
                ? AppColors.gold.withOpacity(0.5)
                : AppColors.panelBorderColor,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: value ? 24 : 2,
              top: 2,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: value ? AppColors.darkBg : AppColors.faintText,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
