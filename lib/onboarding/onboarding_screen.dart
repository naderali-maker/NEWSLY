import 'package:flutter/material.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/routes/app_routes.dart';
import 'package:newsly/onboarding/onboarding_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:newsly/onboarding/onboarding_model.dart';

/// Design tokens matching the Stitch onboarding HTML references.
class _OnboardingTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color secondaryNavy = Color(0xFF243B5A);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onAccentOrange = Color(0xFF172B4D);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFF0F3F8);
  static const Color surfaceContainerHigh = Color(0xFFE6EAF0);
  static const Color onSurfaceVariant = Color(0xFF545F72);
  static const Color outlineVariant = Color(0xFFE6EAF0);

  static const double maxContentWidth = 393.0;
  static const double pageMargin = 20.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterLg = 24.0;
  static const double illustrationHeight = 256.0;
  static const double illustrationRadius = 24.0;
  static const double buttonRadius = 12.0;
  static const double buttonMinHeight = 48.0;

  static const Duration surfaceEnterDuration = Duration(milliseconds: 260);
  static const Curve surfaceEnterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Duration stateChangeDuration = Duration(milliseconds: 120);
}

/// Manages onboarding completion state in [SharedPreferences].
class OnboardingPreferences {
  static const String completedKey = 'onboarding_completed';

  /// Returns whether onboarding has been completed.
  static Future<bool> isCompleted() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(completedKey) ?? false;
  }

  /// Marks onboarding as completed.
  static Future<void> markCompleted() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(completedKey, true);
  }
}

/// First onboarding screen — Discover News by Category.
class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(initialPage: 0);
  }
}

/// Second onboarding screen — Choose Trusted Sources.
class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(initialPage: 1);
  }
}

/// Third onboarding screen — Stay Informed, Clutter-Free.
class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(initialPage: 2);
  }
}

/// Arabic RTL version of [OnboardingScreen1].
class OnboardingScreenArabic1 extends StatelessWidget {
  const OnboardingScreenArabic1({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(
      initialPage: 0,
      forcedLocale: Locale('ar'),
    );
  }
}

/// Arabic RTL version of [OnboardingScreen2].
class OnboardingScreenArabic2 extends StatelessWidget {
  const OnboardingScreenArabic2({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(
      initialPage: 1,
      forcedLocale: Locale('ar'),
    );
  }
}

/// Arabic RTL version of [OnboardingScreen3].
class OnboardingScreenArabic3 extends StatelessWidget {
  const OnboardingScreenArabic3({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingFlow(
      initialPage: 2,
      forcedLocale: Locale('ar'),
    );
  }
}

class _OnboardingFlow extends StatefulWidget {
  final int initialPage;
  final Locale? forcedLocale;

  const _OnboardingFlow({
    required this.initialPage,
    this.forcedLocale,
  });

  @override
  State<_OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<_OnboardingFlow> {
  static const int _totalScreens = 3;

  late final PageController _pageController;
  late int _currentIndex;
  bool _isCompleting = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialPage.clamp(0, _totalScreens - 1);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<OnboardingModel> _buildPages(Locale locale) {
    return [
      OnboardingModel(
        title: AppLocalizations.string(locale, 'onboarding1Title'),
        description: AppLocalizations.string(locale, 'onboarding1Description'),
        imagePath: 'assets/images/onboarding_1.png',
        buttonText: AppLocalizations.onboardingNext(locale),
      ),
      OnboardingModel(
        title: AppLocalizations.string(locale, 'onboarding2Title'),
        description: AppLocalizations.string(locale, 'onboarding2Description'),
        imagePath: 'assets/images/onboarding_2.png',
        buttonText: AppLocalizations.onboardingNext(locale),
      ),
      OnboardingModel(
        title: AppLocalizations.string(locale, 'onboarding3Title'),
        description: AppLocalizations.string(locale, 'onboarding3Description'),
        imagePath: 'assets/images/onboarding_3.png',
        buttonText: AppLocalizations.onboardingGetStarted(locale),
      ),
    ];
  }

  Future<void> _nextScreen() async {
    if (_isCompleting) return;
    if (_currentIndex < _totalScreens - 1) {
      await _pageController.nextPage(
        duration: _OnboardingTokens.surfaceEnterDuration,
        curve: _OnboardingTokens.surfaceEnterCurve,
      );
    } else {
      await _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    if (_isCompleting) return;
    setState(() => _isCompleting = true);
    try {
      await OnboardingPreferences.markCompleted();
      if (!mounted) return;
      await Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    } finally {
      if (mounted) {
        setState(() => _isCompleting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Locale locale =
        widget.forcedLocale ?? Localizations.maybeLocaleOf(context) ?? const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';
    final TextDirection textDirection =
        isArabic ? TextDirection.rtl : Directionality.of(context);
    final bool isRtl = textDirection == TextDirection.rtl;
    final List<OnboardingModel> pages = _buildPages(locale);
    final bool isLast = _currentIndex == _totalScreens - 1;
    final OnboardingModel currentPage = pages[_currentIndex];

    final Widget scaffold = Scaffold(
      backgroundColor: _OnboardingTokens.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _OnboardingTokens.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _OnboardingTokens.pageMargin,
                vertical: _OnboardingTokens.gutterLg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _OnboardingHeader(
                    appName: AppLocalizations.string(
                      locale,
                      'onboardingBrandName',
                    ),
                    isLast: isLast,
                    isArabic: isArabic,
                    skipLabel: AppLocalizations.onboardingSkip(locale),
                    stepLabel: AppLocalizations.onboardingStep(
                      locale,
                      _currentIndex + 1,
                    ),
                    onSkip: _isCompleting ? null : _completeOnboarding,
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: pages.length,
                      onPageChanged: (int index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (BuildContext context, int index) {
                        return _OnboardingSlide(
                          model: pages[index],
                          isArabic: isArabic,
                        );
                      },
                    ),
                  ),
                  _OnboardingFooter(
                    currentIndex: _currentIndex,
                    totalScreens: _totalScreens,
                    stepSemanticsLabel: AppLocalizations.onboardingStep(
                      locale,
                      _currentIndex + 1,
                    ),
                    buttonText: currentPage.buttonText,
                    isLast: isLast,
                    isArabic: isArabic,
                    isRtl: isRtl,
                    onDotTap: (int index) {
                      if (_isCompleting) return;
                      _pageController.animateToPage(
                        index,
                        duration: _OnboardingTokens.surfaceEnterDuration,
                        curve: _OnboardingTokens.surfaceEnterCurve,
                      );
                    },
                    onPressed: _isCompleting ? null : _nextScreen,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.forcedLocale != null) {
      return Directionality(
        textDirection: textDirection,
        child: scaffold,
      );
    }
    return scaffold;
  }
}

class _OnboardingHeader extends StatelessWidget {
  final String appName;
  final bool isLast;
  final bool isArabic;
  final String skipLabel;
  final String stepLabel;
  final VoidCallback? onSkip;

  const _OnboardingHeader({
    required this.appName,
    required this.isLast,
    required this.isArabic,
    required this.skipLabel,
    required this.stepLabel,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.newspaper,
              size: 22,
              color: _OnboardingTokens.primaryNavy,
            ),
            const SizedBox(width: _OnboardingTokens.gutterSm),
            Text(
              appName,
              style: TextStyle(
                fontFamily: isArabic ? null : 'Inter',
                fontSize: 16,
                height: isArabic ? 24 / 16 : 22 / 16,
                fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
                letterSpacing: 0,
                color: _OnboardingTokens.primaryNavy,
              ),
            ),
          ],
        ),
        if (isLast && !isArabic)
          Text(
            stepLabel,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              height: 16 / 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
              color: _OnboardingTokens.onSurfaceVariant,
            ),
          )
        else
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: _OnboardingTokens.onSurfaceVariant,
              padding: const EdgeInsets.symmetric(
                horizontal: _OnboardingTokens.gutter12,
                vertical: _OnboardingTokens.gutterSm,
              ),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  _OnboardingTokens.buttonRadius,
                ),
              ),
              overlayColor: _OnboardingTokens.surfaceContainer,
            ),
            child: Text(
              skipLabel,
              style: TextStyle(
                fontFamily: isArabic ? null : 'Inter',
                fontSize: isArabic ? 12 : 14,
                height: isArabic ? 18 / 12 : 18 / 14,
                fontWeight: FontWeight.w600,
                letterSpacing: isArabic ? 0 : 0.1,
              ),
            ),
          ),
      ],
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  final OnboardingModel model;
  final bool isArabic;

  const _OnboardingSlide({
    required this.model,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: _OnboardingTokens.gutterLg,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: _OnboardingTokens.illustrationHeight,
                    decoration: BoxDecoration(
                      color: _OnboardingTokens.surface,
                      borderRadius: BorderRadius.circular(
                        _OnboardingTokens.illustrationRadius,
                      ),
                      border: Border.all(
                        color: _OnboardingTokens.outlineVariant,
                        width: 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      model.imagePath,
                      width: double.infinity,
                      height: _OnboardingTokens.illustrationHeight,
                      fit: BoxFit.cover,
                      errorBuilder: (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return const Center(
                          child: Icon(
                            Icons.newspaper,
                            size: 64,
                            color: _OnboardingTokens.primaryNavy,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: _OnboardingTokens.gutterLg),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: _OnboardingTokens.gutterSm,
                    ),
                    child: Column(
                      children: [
                        Text(
                          model.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: isArabic ? null : 'Inter',
                            fontSize: isArabic ? 22 : 28,
                            height: isArabic ? 32 / 22 : 34 / 28,
                            fontWeight: FontWeight.w700,
                            letterSpacing: isArabic ? 0 : -0.4,
                            color: _OnboardingTokens.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: _OnboardingTokens.gutter12),
                        Text(
                          model.description,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: isArabic ? null : 'Inter',
                            fontSize: isArabic ? 15 : 16,
                            height: isArabic ? 26 / 15 : 26 / 16,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0,
                            color: _OnboardingTokens.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _OnboardingFooter extends StatelessWidget {
  final int currentIndex;
  final int totalScreens;
  final String stepSemanticsLabel;
  final String buttonText;
  final bool isLast;
  final bool isArabic;
  final bool isRtl;
  final ValueChanged<int> onDotTap;
  final VoidCallback? onPressed;

  const _OnboardingFooter({
    required this.currentIndex,
    required this.totalScreens,
    required this.stepSemanticsLabel,
    required this.buttonText,
    required this.isLast,
    required this.isArabic,
    required this.isRtl,
    required this.onDotTap,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = isLast
        ? _OnboardingTokens.accentOrange
        : _OnboardingTokens.primaryNavy;
    final Color foregroundColor = isLast
        ? _OnboardingTokens.onAccentOrange
        : _OnboardingTokens.onPrimary;
    final Color pressedColor = isLast
        ? _OnboardingTokens.accentOrange.withValues(alpha: 0.9)
        : _OnboardingTokens.secondaryNavy;

    return Padding(
      padding: const EdgeInsets.only(bottom: _OnboardingTokens.gutterSm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: stepSemanticsLabel,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(totalScreens, (int index) {
                final bool isActive = index == currentIndex;
                return GestureDetector(
                  onTap: () => onDotTap(index),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: _OnboardingTokens.stateChangeDuration,
                    curve: Curves.easeOut,
                    width: isActive ? 24 : 8,
                    height: 8,
                    margin: EdgeInsets.only(
                      left: index == 0 ? 0 : _OnboardingTokens.gutterSm / 2,
                      right: index == totalScreens - 1
                          ? 0
                          : _OnboardingTokens.gutterSm / 2,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? _OnboardingTokens.accentOrange
                          : _OnboardingTokens.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: _OnboardingTokens.gutterLg),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ButtonStyle(
                minimumSize: const WidgetStatePropertyAll<Size>(
                  Size(double.infinity, _OnboardingTokens.buttonMinHeight),
                ),
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(
                    horizontal: _OnboardingTokens.gutterLg,
                    vertical: _OnboardingTokens.gutter12,
                  ),
                ),
                elevation: const WidgetStatePropertyAll<double>(0),
                shadowColor: const WidgetStatePropertyAll<Color>(
                  Colors.transparent,
                ),
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.pressed) ||
                        states.contains(WidgetState.hovered)) {
                      return pressedColor;
                    }
                    return backgroundColor;
                  },
                ),
                foregroundColor: WidgetStatePropertyAll<Color>(foregroundColor),
                shape: WidgetStatePropertyAll<OutlinedBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      _OnboardingTokens.buttonRadius,
                    ),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    buttonText,
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: isArabic ? 12 : 14,
                      height: 18 / (isArabic ? 12 : 14),
                      fontWeight: FontWeight.w600,
                      letterSpacing: isArabic ? 0 : 0.1,
                      color: foregroundColor,
                    ),
                  ),
                  const SizedBox(width: _OnboardingTokens.gutterSm),
                  Icon(
                    isRtl ? Icons.arrow_back : Icons.arrow_forward,
                    size: 18,
                    color: foregroundColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
