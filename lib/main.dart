import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:newsly/core/constants/api_config.dart';
import 'package:newsly/core/di/news_dependencies_scope.dart';
import 'package:newsly/core/routes/app_routes.dart';
import 'package:newsly/core/settings/app_settings_scope.dart';
import 'package:newsly/data/datasources/api_manager.dart';
import 'package:newsly/data/repositories/news_repository_impl.dart';
import 'package:newsly/domain/repositories/news_repository.dart';
import 'package:newsly/domain/usecases/get_articles_by_source.dart';
import 'package:newsly/domain/usecases/get_featured_article.dart';
import 'package:newsly/domain/usecases/get_sources.dart';
import 'package:newsly/domain/usecases/search_articles.dart';
import 'package:newsly/features/home/home_screen.dart';
import 'package:newsly/splash_screen.dart';
import 'onboarding/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const NewslyApp());
}

class NewslyApp extends StatefulWidget {
  const NewslyApp({super.key});

  @override
  State<NewslyApp> createState() => _NewslyAppState();
}

class _NewslyAppState extends State<NewslyApp> {
  static const String _themeModeKey = 'theme_mode';
  static const String _localeKey = 'app_locale';
  static const Duration _minSplashDuration = Duration(milliseconds: 1200);

  late final NewsRepository _newsRepository;
  late final GetFeaturedArticleUseCase _getFeaturedArticle;
  late final GetSourcesUseCase _getSources;
  late final GetArticlesBySourceUseCase _getArticlesBySource;
  late final SearchArticlesUseCase _searchArticles;
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  bool _isBootstrapping = true;
  bool _onboardingCompleted = false;

  @override
  void initState() {
    super.initState();
    _newsRepository = NewsRepositoryImpl(ApiManager(ApiConfig.newsApiKey));
    _getFeaturedArticle = GetFeaturedArticleUseCase(_newsRepository);
    _getSources = GetSourcesUseCase(_newsRepository);
    _getArticlesBySource = GetArticlesBySourceUseCase(_newsRepository);
    _searchArticles = SearchArticlesUseCase(_newsRepository);
    _bootstrapApp();
  }

  Future<void> _bootstrapApp() async {
    final Future<void> minDelay = Future<void>.delayed(_minSplashDuration);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool onboardingCompleted =
        prefs.getBool('onboarding_completed') ?? false;
    final String? savedTheme = prefs.getString(_themeModeKey);
    final String? savedLocale = prefs.getString(_localeKey);

    if (mounted &&
        (savedTheme == 'dark' ||
            savedTheme == 'light' ||
            savedLocale == 'ar' ||
            savedLocale == 'en')) {
      setState(() {
        if (savedTheme == 'dark') {
          _themeMode = ThemeMode.dark;
        } else if (savedTheme == 'light') {
          _themeMode = ThemeMode.light;
        }
        if (savedLocale == 'ar' || savedLocale == 'en') {
          _locale = Locale(savedLocale!);
        }
      });
    }

    await minDelay;
    if (!mounted) return;
    setState(() {
      _onboardingCompleted = onboardingCompleted;
      _isBootstrapping = false;
    });
  }

  Future<void> _setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    setState(() => _themeMode = mode);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _themeModeKey,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> _setLocale(Locale locale) async {
    if (_locale.languageCode == locale.languageCode) return;
    setState(() => _locale = locale);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return NewsDependenciesScope(
      getFeaturedArticle: _getFeaturedArticle,
      getSources: _getSources,
      getArticlesBySource: _getArticlesBySource,
      searchArticles: _searchArticles,
      child: AppSettingsScope(
        themeMode: _themeMode,
        locale: _locale,
        onThemeModeChanged: _setThemeMode,
        onLocaleChanged: _setLocale,
        child: MaterialApp(
        title: 'NEWSLY',
        locale: _locale,
        themeMode: _themeMode,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ar'),
        ],
        theme: ThemeData(
          brightness: Brightness.light,
          scaffoldBackgroundColor: const Color(0xFFF7F8FA),
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF172B4D),
            onPrimary: Color(0xFFFFFFFF),
            secondary: Color(0xFF243B5A),
            secondaryContainer: Color(0xFFEBF1FF),
            tertiary: Color(0xFFF4A261),
            onTertiary: Color(0xFF172B4D),
            surface: Color(0xFFFFFFFF),
            onSurface: Color(0xFF172B4D),
            onSurfaceVariant: Color(0xFF545F72),
            outlineVariant: Color(0xFFE6EAF0),
          ),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF081423),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFB4C7F1),
            onPrimary: Color(0xFF041B3C),
            secondary: Color(0xFF96ACD1),
            secondaryContainer: Color(0xFF1D3052),
            tertiary: Color(0xFFF4A261),
            onTertiary: Color(0xFF172B4D),
            surface: Color(0xFF111C2C),
            onSurface: Color(0xFFEBF1FF),
            onSurfaceVariant: Color(0xFFA1ACC1),
            outlineVariant: Color(0xFF263142),
          ),
        ),
        home: _buildHome(),
        routes: {
          AppRoutes.home: (context) => const HomeScreen(),
        },
      ),
    ),
    );
  }

  Widget _buildHome() {
    final Widget destination = _isBootstrapping
        ? const SplashScreen(key: ValueKey('splash'))
        : (_onboardingCompleted
            ? const HomeScreen(key: ValueKey('home'))
            : const OnboardingScreen1(key: ValueKey('onboarding')));

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: destination,
    );
  }
}
