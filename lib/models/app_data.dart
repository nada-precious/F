import 'azkar_model.dart';

class AppData {
  static const String goldColor = '#C9A84C';
  static const String creamColor = '#F0EBE0';
  static const String darkColor = '#071A12';
  static const String darkPanelColor = '#0D3527';

  static final List<Mood> moods = [
    Mood(id: 'grateful', label: 'شاكر', english: 'Grateful', emoji: '🌿'),
    Mood(id: 'anxious', label: 'قلق', english: 'Anxious', emoji: '☁️'),
    Mood(id: 'hopeful', label: 'متفائل', english: 'Hopeful', emoji: '✨'),
    Mood(id: 'tired', label: 'متعب', english: 'Tired', emoji: '🌙'),
    Mood(id: 'joyful', label: 'سعيد', english: 'Joyful', emoji: '☀️'),
    Mood(id: 'sad', label: 'حزين', english: 'Sad', emoji: '💧'),
  ];

  static final List<AzkarCategory> azkarCategories = [
    AzkarCategory(
      id: 'morning',
      label: 'أذكار الصباح',
      english: 'Morning Azkar',
      icon: '🌅',
      count: 18,
      color: '#C9A84C',
    ),
    AzkarCategory(
      id: 'evening',
      label: 'أذكار المساء',
      english: 'Evening Azkar',
      icon: '🌆',
      count: 15,
      color: '#14B8A6',
    ),
    AzkarCategory(
      id: 'sleep',
      label: 'أذكار النوم',
      english: 'Before Sleep',
      icon: '🌙',
      count: 12,
      color: '#7C3AED',
    ),
    AzkarCategory(
      id: 'prayer',
      label: 'أذكار الصلاة',
      english: 'After Prayer',
      icon: '🕌',
      count: 10,
      color: '#059669',
    ),
    AzkarCategory(
      id: 'quran',
      label: 'أذكار القرآن',
      english: 'Quran Azkar',
      icon: '📖',
      count: 8,
      color: '#DC2626',
    ),
    AzkarCategory(
      id: 'general',
      label: 'أذكار عامة',
      english: 'General',
      icon: '💫',
      count: 24,
      color: '#D97706',
    ),
  ];

  static final List<NameOfAllah> namesOfAllah = [
    NameOfAllah(number: 1, arabic: 'الرَّحْمَنُ', transliteration: 'Ar-Rahman', english: 'The Most Gracious'),
    NameOfAllah(number: 2, arabic: 'الرَّحِيمُ', transliteration: 'Ar-Rahim', english: 'The Most Merciful'),
    NameOfAllah(number: 3, arabic: 'الْمَلِكُ', transliteration: 'Al-Malik', english: 'The King'),
    NameOfAllah(number: 4, arabic: 'الْقُدُّوسُ', transliteration: 'Al-Quddus', english: 'The Most Sacred'),
    NameOfAllah(number: 5, arabic: 'السَّلَامُ', transliteration: 'As-Salam', english: 'The Source of Peace'),
    NameOfAllah(number: 6, arabic: 'الْمُؤْمِنُ', transliteration: 'Al-Mumin', english: 'The Guardian of Faith'),
    NameOfAllah(number: 7, arabic: 'الْمُهَيْمِنُ', transliteration: 'Al-Muhaymin', english: 'The Protector'),
    NameOfAllah(number: 8, arabic: 'الْعَزِيزُ', transliteration: 'Al-Aziz', english: 'The Almighty'),
    NameOfAllah(number: 9, arabic: 'الْجَبَّارُ', transliteration: 'Al-Jabbar', english: 'The Compeller'),
    NameOfAllah(number: 10, arabic: 'الْمُتَكَبِّرُ', transliteration: 'Al-Mutakabbir', english: 'The Majestic'),
    NameOfAllah(number: 11, arabic: 'الْخَالِقُ', transliteration: 'Al-Khaliq', english: 'The Creator'),
    NameOfAllah(number: 12, arabic: 'الْبَارِئُ', transliteration: 'Al-Bari', english: 'The Maker'),
    NameOfAllah(number: 13, arabic: 'الْمُصَوِّرُ', transliteration: 'Al-Musawwir', english: 'The Fashioner'),
    NameOfAllah(number: 14, arabic: 'الْغَفَّارُ', transliteration: 'Al-Ghaffar', english: 'The Repeatedly Forgiving'),
    NameOfAllah(number: 15, arabic: 'الْقَهَّارُ', transliteration: 'Al-Qahhar', english: 'The Subduer'),
    NameOfAllah(number: 16, arabic: 'الْوَهَّابُ', transliteration: 'Al-Wahhab', english: 'The Bestower'),
    NameOfAllah(number: 17, arabic: 'الرَّزَّاقُ', transliteration: 'Ar-Razzaq', english: 'The Provider'),
    NameOfAllah(number: 18, arabic: 'الْفَتَّاحُ', transliteration: 'Al-Fattah', english: 'The Opener'),
    NameOfAllah(number: 19, arabic: 'الْعَلِيمُ', transliteration: 'Al-Alim', english: 'The All-Knowing'),
    NameOfAllah(number: 20, arabic: 'الْقَابِضُ', transliteration: 'Al-Qabid', english: 'The Restrainer'),
    NameOfAllah(number: 21, arabic: 'الْبَاسِطُ', transliteration: 'Al-Basit', english: 'The Extender'),
    NameOfAllah(number: 22, arabic: 'اللَّطِيفُ', transliteration: 'Al-Latif', english: 'The Subtle One'),
    NameOfAllah(number: 23, arabic: 'الرَّافِعُ', transliteration: 'Ar-Rafi', english: 'The Exalter'),
    NameOfAllah(number: 24, arabic: 'الْعَلِيُّ', transliteration: 'Al-Ali', english: 'The Most High'),
    NameOfAllah(number: 25, arabic: 'الْكَبِيرُ', transliteration: 'Al-Kabir', english: 'The Most Great'),
    NameOfAllah(number: 26, arabic: 'الْحَفِيظُ', transliteration: 'Al-Hafiz', english: 'The Preserver'),
    NameOfAllah(number: 27, arabic: 'الْمُقِيتُ', transliteration: 'Al-Muqit', english: 'The Sustainer'),
    NameOfAllah(number: 28, arabic: 'الْحَسِيبُ', transliteration: 'Al-Hasib', english: 'The Reckoner'),
    NameOfAllah(number: 29, arabic: 'الْجَلِيلُ', transliteration: 'Al-Jalil', english: 'The Majestic One'),
    NameOfAllah(number: 30, arabic: 'الْكَرِيمُ', transliteration: 'Al-Karim', english: 'The Most Generous'),
    NameOfAllah(number: 31, arabic: 'الرَّقِيبُ', transliteration: 'Ar-Raqib', english: 'The Watchful One'),
    NameOfAllah(number: 32, arabic: 'الْمُجِيبُ', transliteration: 'Al-Mujib', english: 'The Responsive One'),
    NameOfAllah(number: 33, arabic: 'الْوَاسِعُ', transliteration: 'Al-Wasi', english: 'The All-Embracing'),
    NameOfAllah(number: 34, arabic: 'الْحَكِيمُ', transliteration: 'Al-Hakim', english: 'The All-Wise'),
    NameOfAllah(number: 35, arabic: 'الْوَدُودُ', transliteration: 'Al-Wadud', english: 'The Loving One'),
    NameOfAllah(number: 36, arabic: 'الْمَجِيدُ', transliteration: 'Al-Majid', english: 'The Glorious One'),
    NameOfAllah(number: 37, arabic: 'الْبَاعِثُ', transliteration: 'Al-Ba’ith', english: 'The Resurrector'),
    NameOfAllah(number: 38, arabic: 'الشَّهِيدُ', transliteration: 'Ash-Shahid', english: 'The All-Hearing Witness'),
    NameOfAllah(number: 39, arabic: 'الْحَقُّ', transliteration: 'Al-Haqq', english: 'The Absolute Truth'),
    NameOfAllah(number: 40, arabic: 'الْوَكِيلُ', transliteration: 'Al-Wakil', english: 'The Trustee'),
    NameOfAllah(number: 41, arabic: 'الْقَوِيُّ', transliteration: 'Al-Qawiyy', english: 'The All-Strong'),
    NameOfAllah(number: 42, arabic: 'الْمَتِينُ', transliteration: 'Al-Matin', english: 'The Firm One'),
    NameOfAllah(number: 43, arabic: 'الْوَلِيُّ', transliteration: 'Al-Waliyy', english: 'The Sole Controller'),
    NameOfAllah(number: 44, arabic: 'الْحَمِيدُ', transliteration: 'Al-Hamid', english: 'The Praiseworthy'),
    NameOfAllah(number: 45, arabic: 'الْمُحْصِي', transliteration: 'Al-Muhsi', english: 'The All-Enumerating'),
    NameOfAllah(number: 46, arabic: 'الْمُبْدِئُ', transliteration: 'Al-Mubdi', english: 'The Originator'),
    NameOfAllah(number: 47, arabic: 'الْمُعِيدُ', transliteration: 'Al-Mu’id', english: 'The Restorer'),
    NameOfAllah(number: 48, arabic: 'الْمُحْيِي', transliteration: 'Al-Muhyi', english: 'The Giver of Life'),
    NameOfAllah(number: 49, arabic: 'الْمُمِيتُ', transliteration: 'Al-Mumit', english: 'The Creator of Death'),
    NameOfAllah(number: 50, arabic: 'الْحَيُّ', transliteration: 'Al-Hayy', english: 'The Ever-Living One'),
    NameOfAllah(number: 51, arabic: 'الْقَيُّومُ', transliteration: 'Al-Qayyum', english: 'The Self-Existing Sustainer'),
    NameOfAllah(number: 52, arabic: 'الْوَاجِدُ', transliteration: 'Al-Wajid', english: 'The Finder'),
    NameOfAllah(number: 53, arabic: 'الْمَاجِدُ', transliteration: 'Al-Majid', english: 'The Glorious'),
    NameOfAllah(number: 54, arabic: 'الْواحِدُ', transliteration: 'Al-Wahid', english: 'The One'),
    NameOfAllah(number: 55, arabic: 'الصَّمَدُ', transliteration: 'As-Samad', english: 'The Self-Sufficient Master'),
    NameOfAllah(number: 56, arabic: 'الْقَادِرُ', transliteration: 'Al-Qadir', english: 'The Omnipotent'),
    NameOfAllah(number: 57, arabic: 'الْمُقْتَدِرُ', transliteration: 'Al-Muqtadir', english: 'The Creator of All Power'),
    NameOfAllah(number: 58, arabic: 'الْمُقَدِّمُ', transliteration: 'Al-Muqaddim', english: 'The Expediter'),
    NameOfAllah(number: 59, arabic: 'الْمُؤَخِّرُ', transliteration: 'Al-Mu’akhkhir', english: 'The Delayer'),
    NameOfAllah(number: 60, arabic: 'الأَوَّلُ', transliteration: 'Al-Awwal', english: 'The First'),
    NameOfAllah(number: 61, arabic: 'الآخِرُ', transliteration: 'Al-Akhir', english: 'The Last'),
    NameOfAllah(number: 62, arabic: 'الظَّاهِرُ', transliteration: 'Az-Zahir', english: 'The Manifest One'),
    NameOfAllah(number: 63, arabic: 'الْبَاطِنُ', transliteration: 'Al-Batin', english: 'The Hidden One'),
    NameOfAllah(number: 64, arabic: 'الْوَالِي', transliteration: 'Al-Wali', english: 'The Sole Governor'),
    NameOfAllah(number: 65, arabic: 'الْمُتَعَالِي', transliteration: 'Al-Muta’ali', english: 'The Self Exalted'),
    NameOfAllah(number: 66, arabic: 'الْبَرُّ', transliteration: 'Al-Barr', english: 'The Source of All Goodness'),
    NameOfAllah(number: 67, arabic: 'التَّوَّابُ', transliteration: 'At-Tawwab', english: 'The Ever-Acceptor of Repentance'),
    NameOfAllah(number: 68, arabic: 'الْمُنْتَقِمُ', transliteration: 'Al-Muntaqim', english: 'The Avenger'),
    NameOfAllah(number: 69, arabic: 'العَفُوُّ', transliteration: 'Al-‘Afuww', english: 'The Supreme Pardoner'),
    NameOfAllah(number: 70, arabic: 'الرَّؤُوفُ', transliteration: 'Ar-Ra’uf', english: 'The Most Kind'),
    NameOfAllah(number: 71, arabic: 'مَالِكُ الْمُلْكِ', transliteration: 'Malik-ul-Mulk', english: 'Master of the Kingdom'),
    NameOfAllah(number: 72, arabic: 'ذُو الجَلَالِ وَالإِكْرَامِ', transliteration: 'Dhū al-Jalāl wa al-Ikrām', english: 'Lord of Majesty and Honour'),
    NameOfAllah(number: 73, arabic: 'الْمُقْسِطُ', transliteration: 'Al-Muqsit', english: 'The Just One'),
    NameOfAllah(number: 74, arabic: 'الْجَامِعُ', transliteration: 'Al-Jami’', english: 'The Gatherer'),
    NameOfAllah(number: 75, arabic: 'الْغَنِيُّ', transliteration: 'Al-Ghaniy', english: 'The Self-Sufficient'),
    NameOfAllah(number: 76, arabic: 'الْمُغْنِي', transliteration: 'Al-Mughni', english: 'The Enricher'),
    NameOfAllah(number: 77, arabic: 'الْمَانِعُ', transliteration: 'Al-Mani’', english: 'The Preventer'),
    NameOfAllah(number: 78, arabic: 'الضَّارَّ', transliteration: 'Ad-Darr', english: 'The Distresser'),
    NameOfAllah(number: 79, arabic: 'النَّافِعُ', transliteration: 'An-Nafi’', english: 'The Propitious'),
    NameOfAllah(number: 80, arabic: 'النُّورُ', transliteration: 'An-Nur', english: 'The Light'),
    NameOfAllah(number: 81, arabic: 'الْهَادِي', transliteration: 'Al-Hadi', english: 'The Guide'),
    NameOfAllah(number: 82, arabic: 'الْبَدِيعُ', transliteration: 'Al-Badi’', english: 'The Originator'),
    NameOfAllah(number: 83, arabic: 'الْبَاقِي', transliteration: 'Al-Baqi', english: 'The Everlasting'),
    NameOfAllah(number: 84, arabic: 'الْوَارِثُ', transliteration: 'Al-Warith', english: 'The Inheritor'),
    NameOfAllah(number: 85, arabic: 'الرَّشِيدُ', transliteration: 'Ar-Rashid', english: 'The Guide to the Right Path'),
    NameOfAllah(number: 86, arabic: 'الصَّبُورُ', transliteration: 'As-Sabur', english: 'The Patient One'),
    NameOfAllah(number: 87, arabic: 'الْمُجِيبُ', transliteration: 'Al-Mujib', english: 'The Responsive One'),
    NameOfAllah(number: 88, arabic: 'الْوَهَّابُ', transliteration: 'Al-Wahhab', english: 'The Supreme Bestower'),
    NameOfAllah(number: 89, arabic: 'الرَّزَّاقُ', transliteration: 'Ar-Razzaq', english: 'The Ever-Providing'),
    NameOfAllah(number: 90, arabic: 'الْفَتَّاحُ', transliteration: 'Al-Fattah', english: 'The Opener'),
    NameOfAllah(number: 91, arabic: 'الْعَلِيمُ', transliteration: 'Al-Alim', english: 'The All-Knowing'),
    NameOfAllah(number: 92, arabic: 'الْمَلِكُ', transliteration: 'Al-Malik', english: 'The King'),
    NameOfAllah(number: 93, arabic: 'الْقُدُّوسُ', transliteration: 'Al-Quddus', english: 'The Most Sacred'),
    NameOfAllah(number: 94, arabic: 'السَّلَامُ', transliteration: 'As-Salam', english: 'The Source of Peace'),
    NameOfAllah(number: 95, arabic: 'الْمُؤْمِنُ', transliteration: 'Al-Mu’min', english: 'The Giver of Faith'),
    NameOfAllah(number: 96, arabic: 'الْمُهَيْمِنُ', transliteration: 'Al-Muhaymin', english: 'The Protector'),
    NameOfAllah(number: 97, arabic: 'الْعَزِيزُ', transliteration: 'Al-Aziz', english: 'The Almighty'),
    NameOfAllah(number: 98, arabic: 'الْجَبَّارُ', transliteration: 'Al-Jabbar', english: 'The Compeller'),
    NameOfAllah(number: 99, arabic: 'الْمُتَكَبِّرُ', transliteration: 'Al-Mutakabbir', english: 'The Supreme'),
  ];

  static final List<Azkar> morningAzkar = [
    Azkar(
      arabic: 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ',
      translation:
          'We have reached the morning and at this very time unto Allah belongs all sovereignty, and all praise is for Allah.',
      repeat: 1,
      source: 'Abu Dawud',
    ),
    Azkar(
      arabic:
          'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ',
      translation:
          'O Allah, by You we enter the morning and by You we enter the evening, by You we live and by You we die, and to You is the resurrection.',
      repeat: 1,
      source: 'At-Tirmidhi',
    ),
    Azkar(
      arabic: 'سُبْحَانَ اللهِ وَبِحَمْدِهِ',
      translation: 'Glory is to Allah and praise is to Him.',
      repeat: 100,
      source: 'Al-Bukhari',
    ),
    Azkar(
      arabic: 'لَا إِلَهَ إِلَّا اللهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ',
      translation:
          'None has the right to be worshipped except Allah, alone, without partner. To Him belongs all sovereignty and praise.',
      repeat: 10,
      source: 'Muslim',
    ),
    Azkar(
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ',
      translation:
          'O Allah, You are my Lord, none has the right to be worshipped except You, You created me and I am Your servant.',
      repeat: 1,
      source: 'Al-Bukhari',
    ),
  ];

  static final List<Azkar> eveningAzkar = [
    Azkar(
      arabic: 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ',
      translation: 'We have reached the evening and at this time unto Allah belongs all sovereignty.',
      repeat: 1,
      source: 'Abu Dawud',
    ),
    Azkar(
      arabic: 'اللَّهُمَّ أَنْتَ النُّور وَأَنْتَ الْحُجَّة',
      translation: 'O Allah, You are the Light and You are the Guide.',
      repeat: 1,
      source: 'At-Tirmidhi',
    ),
  ];

  static Map<String, List<Azkar>> getAzkarByCategory(String categoryId) {
    switch (categoryId) {
      case 'morning':
        return {'morning': morningAzkar};
      case 'evening':
        return {'evening': eveningAzkar};
      default:
        return {'morning': morningAzkar};
    }
  }
}
