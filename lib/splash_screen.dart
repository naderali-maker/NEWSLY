import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:newsly/core/localization/app_localizations.dart';

/// Design tokens matching the Stitch Splash Screen HTML reference.
class _SplashTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color darkBackground = Color(0xFF081423);
  static const Color secondaryNavy = Color(0xFF243B5A);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color darkOnBackground = Color(0xFFEBF1FF);
  static const Color darkOutlineVariant = Color(0xFF263142);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);

  static const double maxContentWidth = 393.0;
  static const double pageMargin = 20.0;
  static const double sectionPadding = 40.0;
  static const double logoSize = 80.0;
  static const double logoRadius = 24.0;
  static const double dotSize = 12.0;
  static const double progressWidth = 128.0;
  static const double progressHeight = 4.0;
  static const double progressFillWidth = 64.0;
}

/// NEWSLY Splash Screen matching the Arabic RTL Stitch reference.
class SplashScreen extends StatefulWidget {
  final Locale? forcedLocale;
  final VoidCallback? onBrandTap;

  const SplashScreen({
    super.key,
    this.forcedLocale,
    this.onBrandTap,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseOpacity;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseOpacity = Tween<double>(begin: 1.0, end: 0.45).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Locale locale = widget.forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';
    final TextDirection textDirection =
        isArabic ? TextDirection.rtl : Directionality.of(context);

    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color backgroundColor =
        isDark ? _SplashTokens.darkBackground : _SplashTokens.primaryNavy;
    final Color titleColor =
        isDark ? _SplashTokens.darkOnBackground : _SplashTokens.onPrimary;

    final Widget scaffold = AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: backgroundColor,
        systemNavigationBarColor: backgroundColor,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _SplashTokens.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _SplashTokens.pageMargin,
                vertical: _SplashTokens.sectionPadding,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 24),

                  // Brand mark & wordmark
                  GestureDetector(
                    onTap: widget.onBrandTap,
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: _SplashTokens.logoSize,
                          height: _SplashTokens.logoSize,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: _SplashTokens.logoSize,
                                height: _SplashTokens.logoSize,
                                decoration: BoxDecoration(
                                  color: _SplashTokens.secondaryNavy,
                                  borderRadius: BorderRadius.circular(
                                    _SplashTokens.logoRadius,
                                  ),
                                  border: Border.all(
                                    color: _SplashTokens.darkOutlineVariant,
                                    width: 1,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.newspaper,
                                  size: 40,
                                  color: _SplashTokens.accentOrange,
                                ),
                              ),
                              PositionedDirectional(
                                top: -4,
                                end: -4,
                                child: Container(
                                  width: _SplashTokens.dotSize,
                                  height: _SplashTokens.dotSize,
                                  decoration: const BoxDecoration(
                                    color: _SplashTokens.accentOrange,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'NEWSLY',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: titleColor,
                            fontSize: 34,
                            height: 40 / 34,
                            letterSpacing: -0.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.string(locale, 'splashTagline'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: isArabic ? null : 'Inter',
                            color: _SplashTokens.darkOnSurfaceVariant,
                            fontSize: isArabic ? 15 : 16,
                            height: 26 / (isArabic ? 15 : 16),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom loading indicator & label
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: _SplashTokens.progressWidth,
                          height: _SplashTokens.progressHeight,
                          decoration: BoxDecoration(
                            color: _SplashTokens.secondaryNavy,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          clipBehavior: Clip.antiAlias,
                          alignment: AlignmentDirectional.centerStart,
                          child: FadeTransition(
                            opacity: _pulseOpacity,
                            child: Container(
                              width: _SplashTokens.progressFillWidth,
                              height: _SplashTokens.progressHeight,
                              decoration: BoxDecoration(
                                color: _SplashTokens.accentOrange,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          AppLocalizations.string(locale, 'splashLoadingLabel'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: isArabic ? null : 'Inter',
                            color: _SplashTokens.darkOnSurfaceVariant,
                            fontSize: 12,
                            height: 18 / 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
