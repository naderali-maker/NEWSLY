import 'package:flutter/material.dart';

/// Provides localized strings for the NEWSLY app.
class AppLocalizations {
  /// Arabic locale strings
  static const Map<String, String> arabic = {
    'appName': 'NEWSLY',
    'tagline': 'تجربة الأخبار الشخصية',
    'onboardingSkip': 'تخطي',
    'onboardingBrandName': 'نيوزلي',
    'onboardingNext': 'التالي',
    'onboardingGetStarted': 'ابدأ الآن',
    'onboardingStep1Of3': 'الخطوة 1 من 3',
    'onboardingStep2Of3': 'الخطوة 2 من 3',
    'onboardingStep3Of3': 'الخطوة 3 من 3',
    'onboarding1Title': 'اكتشف الأخبار حسب التصنيف',
    'onboarding1Description':
        'تصفح أهم التقارير في التكنولوجيا والأعمال والعلوم والصحة والرياضة في تجربة قراءة هادئة.',
    'onboarding2Title': 'اختر مصادرك الموثوقة',
    'onboarding2Description':
        'استعرض المؤسسات الإخبارية المعتمدة في كل مجال واختر الناشر الذي تفضله بسهولة.',
    'onboarding3Title': 'ابقَ على اطلاع دائم',
    'onboarding3Description':
        'اقرأ الملخصات التحريرية دون تشتيت، وانتقل إلى المقال الكامل على الموقع الأصلي بضغطة واحدة.',
    'homeOpenMenu': 'فتح القائمة',
    'homeSearchNews': 'البحث في الأخبار',
    'homeGreeting': 'صباح الخير، أيها القارئ',
    'homeSubtitle':
        'اختر تصنيفاً لاستكشاف المصادر الموثوقة وأهم تقارير اليوم.',
    'homeDarkGreeting': 'النسخة المسائية',
    'homeDarkSubtitle': 'قراءة هادئة مريحة للعين عبر 7 فئات إخبارية مختارة.',
    'homeEditorsPick': 'اختيار المحرر',
    'homeFeaturedTitle':
        'جيل جديد من المعالجات الذكية وسلاسل الإمداد العالمية',
    'homeReadBriefing': 'اقرأ الموجز',
    'homeBrowseCategories': 'تصفح الأقسام',
    'homeTopicsCount': '٧ أقسام',
    'categoryGeneral': 'أخبار عامة',
    'categoryGeneralSources': '٢٤ مصدراً',
    'categoryBusiness': 'الأعمال',
    'categoryBusinessSources': '١٦ مصدراً',
    'categoryEntertainment': 'الترفيه',
    'categoryEntertainmentSources': '١٤ مصدراً',
    'categoryHealth': 'الصحة',
    'categoryHealthSources': '١١ مصدراً',
    'categoryScience': 'العلوم',
    'categoryScienceSources': '١٢ مصدراً',
    'categorySports': 'الرياضة',
    'categorySportsSources': '١٩ مصدراً',
    'categoryTechnology': 'التكنولوجيا',
    'categoryTechnologySources': '١٨ مصدراً معتمداً',
    'drawerEdition': 'النسخة التحريرية',
    'drawerCloseMenu': 'إغلاق القائمة',
    'drawerHome': 'الرئيسية',
    'drawerAbout': 'عن التطبيق',
    'drawerAppearance': 'المظهر',
    'drawerLight': 'فاتح',
    'drawerDark': 'داكن',
    'drawerLanguage': 'اللغة',
    'drawerVersion': 'NEWSLY v1.0',
    'drawerFlutterReady': 'إصدار RTL',
    'sourcesBackToHome': 'العودة إلى الرئيسية',
    'sourcesSearch': 'البحث في المصادر',
    'sourcesSubtitle': 'اختر مصدراً لمتابعة أحدث المقالات.',
    'sourcesPopular': 'رائج',
    'newsBackToSources': 'العودة إلى المصادر',
    'newsSearchSource': 'البحث في المقالات',
    'newsFeatured': 'خبر مميز',
    'newsLatestStories': 'أحدث الأخبار',
    'detailsBack': 'العودة إلى المقالات',
    'detailsShare': 'مشاركة المقال',
    'detailsBy': 'بقلم',
    'detailsReadFullArticle': 'اقرأ المقال كاملاً',
    'detailsOpenArticleHint': 'المصدر الأصلي:',
    'detailsShareHint': 'رابط المقال جاهز للمشاركة:',
    'searchBack': 'رجوع',
    'searchPlaceholder': 'ابحث في المقالات والمصادر...',
    'searchClear': 'مسح البحث',
    'searchEmptyTitle': 'لا توجد نتائج مطابقة',
    'searchEmptyBody':
        'جرّب البحث بكلمة أخرى أو تصفح الأقسام من الصفحة الرئيسية.',
    'searchReset': 'إعادة البحث',
    'statesTitle': 'حالات التحميل والخطأ',
    'statesBack': 'العودة إلى الرئيسية',
    'statesLoadingHeading': 'حالة التحميل',
    'statesFetchingFeed': 'جاري الجلب...',
    'statesEmptyHeading': 'حالة عدم وجود أخبار',
    'statesEmptyTitle': 'لا توجد أخبار متاحة حالياً',
    'statesEmptyBody':
        'لم ينشر هذا المصدر مقالات جديدة بعد. يمكنك تصفح مصادر أخرى.',
    'statesBrowseSources': 'تصفح المصادر',
    'statesErrorHeading': 'حالة خطأ الاتصال',
    'statesErrorTitle': 'تعذر تحميل الأخبار',
    'statesErrorBody': 'يرجى التحقق من اتصالك بالإنترنت والمحاولة مرة أخرى.',
    'statesRetry': 'إعادة المحاولة',
    'statesRetryTriggered': 'تم تفعيل إعادة المحاولة التجريبية.',
    'statesBrowseTriggered': 'تم تفعيل تصفح المصادر التجريبي.',
    'splashTagline': 'صحافة مستقلة، منتقاة بعناية',
    'splashLoadingLabel': 'جاري تحميل عدد اليوم',
    'searchPromptTitle': 'ابحث في الأخبار',
    'searchPromptBody':
        'اكتب كلمة مفتاحية أو اسم موضوع أو مصدر للعثور على أحدث المقالات.',
    'unknownAuthor': 'هيئة التحرير',
    'loadMore': 'تحميل المزيد',
    'exploreSources': 'استكشف المصادر',
  };

  /// English locale strings
  static const Map<String, String> english = {
    'appName': 'NEWSLY',
    'tagline': 'Your personalized news experience',
    'onboardingSkip': 'Skip',
    'onboardingBrandName': 'NEWSLY',
    'onboardingNext': 'Next',
    'onboardingGetStarted': 'Get Started',
    'onboardingStep1Of3': 'Step 1 of 3',
    'onboardingStep2Of3': 'Step 2 of 3',
    'onboardingStep3Of3': 'Step 3 of 3',
    'onboarding1Title': 'Discover News by Category',
    'onboarding1Description':
        'Explore curated stories across Technology, Business, Science, Health, and World Affairs in one calm feed.',
    'onboarding2Title': 'Choose Trusted Sources',
    'onboarding2Description':
        'Select directly from respected global publishers and independent newsrooms within every category.',
    'onboarding3Title': 'Stay Informed, Clutter-Free',
    'onboarding3Description':
        'Read distraction-free summaries and jump straight to the original publisher whenever you want the full story.',
    'homeOpenMenu': 'Open menu',
    'homeSearchNews': 'Search news',
    'homeGreeting': 'Good Morning, Reader',
    'homeSubtitle':
        "Pick a category to explore trusted publishers and today's top reporting.",
    'homeDarkGreeting': 'Evening Edition',
    'homeDarkSubtitle':
        'Calm, low-glare reading across 7 curated news categories.',
    'homeEditorsPick': "Editor's Pick",
    'homeFeaturedTitle': 'Next-Gen Silicon & Global Tech Supply Chains',
    'homeReadBriefing': 'Read briefing',
    'homeBrowseCategories': 'Browse Categories',
    'homeTopicsCount': '7 Topics',
    'categoryGeneral': 'General',
    'categoryGeneralSources': '24 Sources',
    'categoryBusiness': 'Business',
    'categoryBusinessSources': '16 Sources',
    'categoryEntertainment': 'Entertainment',
    'categoryEntertainmentSources': '14 Sources',
    'categoryHealth': 'Health',
    'categoryHealthSources': '11 Sources',
    'categoryScience': 'Science',
    'categoryScienceSources': '12 Sources',
    'categorySports': 'Sports',
    'categorySportsSources': '19 Sources',
    'categoryTechnology': 'Technology',
    'categoryTechnologySources': '18 Verified Publishers',
    'drawerEdition': 'Editorial Edition',
    'drawerCloseMenu': 'Close menu',
    'drawerHome': 'Home',
    'drawerAbout': 'About NEWSLY',
    'drawerAppearance': 'Appearance',
    'drawerLight': 'Light',
    'drawerDark': 'Dark',
    'drawerLanguage': 'Language',
    'drawerVersion': 'NEWSLY v1.0',
    'drawerFlutterReady': 'Flutter Ready',
    'sourcesBackToHome': 'Back to Home',
    'sourcesSearch': 'Search sources',
    'sourcesSubtitle': 'Select a publisher to read their latest reporting.',
    'sourcesPopular': 'Popular',
    'newsBackToSources': 'Back to Sources',
    'newsSearchSource': 'Search articles',
    'newsFeatured': 'Featured',
    'newsLatestStories': 'Latest Stories',
    'detailsBack': 'Back to articles',
    'detailsShare': 'Share article',
    'detailsBy': 'By',
    'detailsReadFullArticle': 'Read Full Article',
    'detailsOpenArticleHint': 'Original source:',
    'detailsShareHint': 'Article link ready to share:',
    'searchBack': 'Back',
    'searchPlaceholder': 'Search articles, topics...',
    'searchClear': 'Clear search',
    'searchEmptyTitle': 'No Matching Articles',
    'searchEmptyBody':
        'Try another keyword, publisher name, or browse categories from Home.',
    'searchReset': 'Reset Search',
    'statesTitle': 'System States',
    'statesBack': 'Back to Home',
    'statesLoadingHeading': 'Loading State',
    'statesFetchingFeed': 'Fetching feed...',
    'statesEmptyHeading': 'Empty State',
    'statesEmptyTitle': 'No News Available',
    'statesEmptyBody':
        'There are no published articles for this source right now. Check back soon or pick another publisher.',
    'statesBrowseSources': 'Browse Sources',
    'statesErrorHeading': 'Error State',
    'statesErrorTitle': 'Connection Error',
    'statesErrorBody':
        'Failed to load news. Please check your internet connection and try again.',
    'statesRetry': 'Retry',
    'statesRetryTriggered': 'Demo retry action triggered.',
    'statesBrowseTriggered': 'Demo browse sources action triggered.',
    'splashTagline': 'Independent Journalism, Curated',
    'splashLoadingLabel': "Loading today's edition",
    'searchPromptTitle': 'Search the News',
    'searchPromptBody':
        'Type a keyword, topic, or publisher name to find the latest articles.',
    'unknownAuthor': 'Editorial Staff',
    'loadMore': 'Load More',
    'exploreSources': 'Explore Sources',
  };

  /// Current locale strings
  static Map<String, String> of(Locale locale) {
    return locale.languageCode == 'ar' ? arabic : english;
  }

  /// App name based on locale
  static String appName(Locale locale) => of(locale)['appName']!;

  /// Tagline based on locale
  static String tagline(Locale locale) => of(locale)['tagline']!;

  /// Localized string lookup with English fallback.
  static String string(Locale locale, String key) =>
      of(locale)[key] ?? english[key] ?? key;

  static String onboardingSkip(Locale locale) => string(locale, 'onboardingSkip');
  static String onboardingNext(Locale locale) => string(locale, 'onboardingNext');
  static String onboardingGetStarted(Locale locale) =>
      string(locale, 'onboardingGetStarted');
  static String onboardingStep(Locale locale, int step) =>
      string(locale, 'onboardingStep${step}Of3');

  static String sourcesCount(Locale locale, int count) {
    if (locale.languageCode == 'ar') {
      if (count == 1) return 'مصدر واحد';
      if (count == 2) return 'مصدران';
      if (count >= 3 && count <= 10) return '$count مصادر';
      return '$count مصدرًا';
    }
    return count == 1 ? '1 Source' : '$count Sources';
  }

  static String searchResultsCount(
    Locale locale,
    int count,
    String query,
  ) {
    final String trimmed = query.trim();
    if (locale.languageCode == 'ar') {
      final String label = count == 1
          ? 'نتيجة واحدة'
          : count == 2
              ? 'نتيجتان'
              : (count >= 3 && count <= 10)
                  ? '$count نتائج'
                  : '$count نتيجة';
      return trimmed.isEmpty ? label : '$label عن «$trimmed»';
    }
    final String label = count == 1 ? '1 result' : '$count results';
    return trimmed.isEmpty ? label : '$label for "$trimmed"';
  }
}
