import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../models/azkar_model.dart';
import '../widgets/app_theme.dart';

class NamesOfAllahScreen extends StatefulWidget {
  const NamesOfAllahScreen({Key? key}) : super(key: key);

  @override
  State<NamesOfAllahScreen> createState() => _NamesOfAllahScreenState();
}

class _NamesOfAllahScreenState extends State<NamesOfAllahScreen> {
  NameOfAllah? _selectedName;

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
                        'Asmaul Husna',
                        style: AppTheme.englishTitle(fontSize: 18),
                      ),
                      Text(
                        'The 99 Beautiful Names of Allah',
                        style: AppTheme.englishText(fontSize: 11, color: AppColors.faintText),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arabic heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'أسماء الله الحسنى',
                style: AppTheme.arabicTitle(fontSize: 28),
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(height: 20),

            // Grid of names
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ...AppData.namesOfAllah.map((name) {
                      final isSelected = _selectedName?.number == name.number;
                      return GestureDetector(
                        onTap: () => setState(
                          () => _selectedName = isSelected ? null : name,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.gold.withOpacity(0.13)
                                : AppColors.panelColor,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.gold.withOpacity(0.4)
                                  : AppColors.panelBorderColor,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.gold.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  '${name.number}',
                                  style: AppTheme.englishText(
                                    color: AppColors.gold,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name.arabic,
                                    style: AppTheme.arabicText(
                                      color: AppColors.gold,
                                      fontSize: 16,
                                    ),
                                    textDirection: TextDirection.rtl,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    name.transliteration,
                                    style: AppTheme.englishText(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    name.english,
                                    style: AppTheme.englishText(
                                      fontSize: 10,
                                      color: AppColors.faintText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                    // Placeholder for more names
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.panelColor,
                        border: Border.all(
                          color: AppColors.panelBorderColor,
                          strokeAlign: BorderSide.strokeAlignOutside,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          '+ ${99 - AppData.namesOfAllah.length} more names',
                          style: AppTheme.englishText(color: AppColors.veryFaintText),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Selected detail
            if (_selectedName != null)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.08),
                    border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'NAME #${_selectedName!.number}',
                            style: AppTheme.englishText(
                              color: AppColors.gold,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => setState(() => _selectedName = null),
                            child: const Icon(Icons.close, size: 16, color: AppColors.faintText),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _selectedName!.arabic,
                        style: AppTheme.arabicTitle(fontSize: 28),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _selectedName!.transliteration,
                        style: AppTheme.englishText(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _selectedName!.english,
                        style: AppTheme.englishText(
                          fontSize: 12,
                          color: AppColors.faintText,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
