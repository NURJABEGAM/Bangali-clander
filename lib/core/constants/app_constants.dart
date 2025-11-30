class AppConstants {
  static const String appName = 'Bangla Calendar AI';
  static const String appVersion = '1.0.0';
  
  // API Keys (should be stored securely in production)
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY';
  
  // Database
  static const String calendarDbName = 'calendar_db';
  static const String settingsDbName = 'settings_db';
  
  // Asset Paths
  static const String riveAnimationsPath = 'assets/animations/';
  static const String modelsPath = 'assets/models/';
  static const String imagesPath = 'assets/images/';
  
  // Notification Channels
  static const String calendarNotificationsChannel = 'calendar_notifications';
  static const String aiAssistantChannel = 'ai_assistant';
  
  // WorkManager Tasks
  static const String dailyUpdateTask = 'daily_calendar_update';
  static const String notificationCheckTask = 'notification_check';
  
  // AR Compass
  static const double arUpdateInterval = 0.016; // 60 FPS
  
  // Calendar Data
  static const List<String> bengaliMonths = [
    'বৈশাখ', 'জ্যৈষ্ঠ', 'আষাঢ়', 'শ্রাবণ', 'ভাদ্র', 'আশ্বিন',
    'কার্তিক', 'অগ্রহায়ণ', 'পৌষ', 'মাঘ', 'ফাল্গুন', 'চৈত্র'
  ];
  
  static const List<String> bengaliWeekdays = [
    'রবিবার', 'সোমবার', 'মঙ্গলবার', 'বুধবার', 
    'বৃহস্পতিবার', 'শুক্রবার', 'শনিবার'
  ];
  
  static const List<String> tithis = [
    'শুক্ল পক্ষ', 'কৃষ্ণ পক্ষ'
  ];
  
  static const List<String> nakshatras = [
    'অশ্বিনী', 'ভরণী', 'কৃত্তিকা', 'রোহিণী', 'মৃগশিরা',
    'আর্দ্রা', 'পুনর্বসু', 'পুষ্যা', 'অশ্লেষা', 'মঘা',
    'পূর্বফাল্গুনী', 'উত্তরফাল্গুনী', 'হস্তা', 'চিত্রা',
    'স্বাতী', 'বিশাখা', 'অনুরাধা', 'জ্যেষ্ঠা', 'মূলা',
    'পূর্বাষাঢ়া', 'উত্তরাষাঢ়া', 'শ্রবণা', 'ধনিষ্ঠা',
    'শতভিষা', 'পূর্বভাদ্রপদ', 'উত্তরভাদ্রপদ', 'রেবতী'
  ];
  
  static const List<String> yogas = [
    'বিষ্কুম্ভ', 'প্রীতি', 'আয়ুষ্মান', 'সৌভাগ্য', 'শোভন',
    'অতিগণ্ড', 'সুকর্মা', 'ধৃতি', 'শূল', 'গণ্ড',
    'বৃদ্ধি', 'ধ্রুব', 'ব্যাঘাত', 'হর্ষণ', 'বজ্র',
    'সিদ্ধি', 'ব্যতীপাত', 'বরীয়ান', 'পরিঘ', 'শিব',
    'সিদ্ধ', 'সাধ্য', 'শুভ', 'শুক্ল', 'ব্রহ্ম', 'ইন্দ্র', 'বৈধৃতি'
  ];
  
  static const List<String> karanas = [
    'বব', 'বালব', 'কৌলব', 'তৈতিল', 'গর', 'বণিজ', 'ভদ্র',
    'ভাব', 'বালব', 'কৌলব', 'তৈতিল', 'গর', 'বণিজ', 'ভদ্র', 'শকুন',
    'চতুষ্পদ', 'নাগ', 'কিন্স্তুঘ্ন'
  ];
  
  // Regional Festivals
  static const Map<String, List<String>> regionalFestivals = {
    'kolkata': [
      'দুর্গা পূজা', 'কালী পূজা', 'জগদ্ধাত্রী পূজা', 
      'রথযাত্রা', 'লক্ষ্মী পূজা', 'সরস্বতী পূজা'
    ],
    'dhaka': [
      'দুর্গা পূজা', 'কালী পূজা', 'জগন্নাথ রথযাত্রা', 
      'লক্ষ্মী পূজা', 'সরস্বতী পূজা', 'বাসন্তী পূজা'
    ],
    'sylhet': [
      'দুর্গা পূজা', 'মণিপুরী ফেস্টিভাল', 'হাজং উৎসব'
    ],
  };
  
  static const List<String> auspiciousActivities = [
    'বিবাহ', 'গৃহপ্রবেশ', 'ব্যবসা শুরু', 'যাত্রা', 
    'শিক্ষা শুরু', 'ক্রয়-বিক্রয়', 'কৃষিকাজ', 'সন্তান নামকরণ'
  ];
}