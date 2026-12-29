import 'package:flutter/material.dart';
import 'package:newsly/core/localization/app_localizations.dart';

/// Design tokens matching the Stitch Loading, Empty & Error States HTML reference.
class _StateTokens {
  // Light tokens
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightSecondary = Color(0xFF243B5A);
  static const Color lightSecondaryContainer = Color(0xFFEBF1FF);
  static const Color lightSurfaceContainer = Color(0xFFF0F3F8);
  static const Color lightSurfaceContainerHigh = Color(0xFFE6EAF0);
  static const Color lightOutlineVariant = Color(0xFFE6EAF0);
  static const Color lightErrorContainer = Color(0xFFFFEDEB);
  static const Color lightOnErrorContainer = Color(0xFF8F0D19);

  // Dark tokens
  static const Color darkSurface = Color(0xFF111C2C);
  static const Color darkOnSurface = Color(0xFFEBF1FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);
  static const Color darkPrimary = Color(0xFFB4C7F1);
  static const Color darkOnPrimary = Color(0xFF041B3C);
  static const Color darkSecondary = Color(0xFF96ACD1);
  static const Color darkSecondaryContainer = Color(0xFF1D3052);
  static const Color darkSurfaceContainer = Color(0xFF152030);
  static const Color darkSurfaceContainerHigh = Color(0xFF202A3B);
  static const Color darkOutlineVariant = Color(0xFF263142);
  static const Color darkErrorContainer = Color(0xFF8F0D19);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD7);

  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double skeletonImageHeight = 128.0;
  static const double sourceAvatarSize = 44.0;
  static const double iconBadgeSize = 48.0;
  static const double secondaryButtonHeight = 44.0;
  static const double primaryButtonHeight = 48.0;
}

/// Reusable animated pulse wrapper matching Tailwind `animate-pulse`.
class _PulseBox extends StatefulWidget {
  final Widget child;

  const _PulseBox({required this.child});

  @override
  State<_PulseBox> createState() => _PulseBoxState();
}

class _PulseBoxState extends State<_PulseBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _opacity = Tween<double>(begin: 1.0, end: 0.45).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}

/// Reusable pulsing news article loading skeleton matching Stitch.
class NewsCardSkeleton extends StatelessWidget {
  final String? semanticLabel;

  const NewsCardSkeleton({super.key, this.semanticLabel});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color surface =
        isDark ? _StateTokens.darkSurface : _StateTokens.lightSurface;
    final Color outlineVariant = isDark
        ? _StateTokens.darkOutlineVariant
        : _StateTokens.lightOutlineVariant;
    final Color blockHigh = isDark
        ? _StateTokens.darkSurfaceContainerHigh
        : _StateTokens.lightSurfaceContainerHigh;
    final Color blockLow = isDark
        ? _StateTokens.darkSurfaceContainer
        : _StateTokens.lightSurfaceContainer;

    return Semantics(
      label: semanticLabel ?? 'Loading article',
      liveRegion: true,
      child: _PulseBox(
        child: Container(
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(_StateTokens.radiusLg),
            border: Border.all(color: outlineVariant, width: 1),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: _StateTokens.skeletonImageHeight,
                color: blockHigh,
              ),
              Padding(
                padding: const EdgeInsets.all(_StateTokens.gutterMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12,
                      width: 80,
                      decoration: BoxDecoration(
                        color: blockHigh,
                        borderRadius:
                            BorderRadius.circular(_StateTokens.radiusSm),
                      ),
                    ),
                    const SizedBox(height: _StateTokens.gutterSm),
                    Container(
                      height: 16,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: blockHigh,
                        borderRadius:
                            BorderRadius.circular(_StateTokens.radiusSm),
                      ),
                    ),
                    const SizedBox(height: _StateTokens.gutterSm),
                    FractionallySizedBox(
                      widthFactor: 0.66,
                      child: Container(
                        height: 12,
                        decoration: BoxDecoration(
                          color: blockLow,
                          borderRadius:
                              BorderRadius.circular(_StateTokens.radiusSm),
                        ),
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
  }
}

/// Reusable pulsing source row loading skeleton matching Stitch.
class SourceCardSkeleton extends StatelessWidget {
  final String? semanticLabel;

  const SourceCardSkeleton({super.key, this.semanticLabel});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color surface =
        isDark ? _StateTokens.darkSurface : _StateTokens.lightSurface;
    final Color outlineVariant = isDark
        ? _StateTokens.darkOutlineVariant
        : _StateTokens.lightOutlineVariant;
    final Color blockHigh = isDark
        ? _StateTokens.darkSurfaceContainerHigh
        : _StateTokens.lightSurfaceContainerHigh;
    final Color blockLow = isDark
        ? _StateTokens.darkSurfaceContainer
        : _StateTokens.lightSurfaceContainer;

    return Semantics(
      label: semanticLabel ?? 'Loading source',
      liveRegion: true,
      child: _PulseBox(
        child: Container(
          padding: const EdgeInsets.all(_StateTokens.gutterMd),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(_StateTokens.radiusLg),
            border: Border.all(color: outlineVariant, width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: _StateTokens.sourceAvatarSize,
                height: _StateTokens.sourceAvatarSize,
                decoration: BoxDecoration(
                  color: blockHigh,
                  borderRadius: BorderRadius.circular(_StateTokens.radiusMd),
                ),
              ),
              const SizedBox(width: _StateTokens.gutter12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 16,
                      width: 112,
                      decoration: BoxDecoration(
                        color: blockHigh,
                        borderRadius:
                            BorderRadius.circular(_StateTokens.radiusSm),
                      ),
                    ),
                    const SizedBox(height: _StateTokens.gutterXs),
                    FractionallySizedBox(
                      widthFactor: 0.78,
                      child: Container(
                        height: 12,
                        decoration: BoxDecoration(
                          color: blockLow,
                          borderRadius:
                              BorderRadius.circular(_StateTokens.radiusSm),
                        ),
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
  }
}

/// Reusable loading state combining article and source skeleton placeholders.
class NewslyLoadingState extends StatelessWidget {
  final int articleSkeletonCount;
  final int sourceSkeletonCount;

  const NewslyLoadingState({
    super.key,
    this.articleSkeletonCount = 1,
    this.sourceSkeletonCount = 1,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> children = [];
    for (int i = 0; i < articleSkeletonCount; i++) {
      if (children.isNotEmpty) {
        children.add(const SizedBox(height: _StateTokens.gutter12));
      }
      children.add(const NewsCardSkeleton());
    }
    for (int i = 0; i < sourceSkeletonCount; i++) {
      if (children.isNotEmpty) {
        children.add(const SizedBox(height: _StateTokens.gutter12));
      }
      children.add(const SourceCardSkeleton());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }
}

/// Reusable Empty State card matching Stitch, ready for API integration.
class NewslyEmptyState extends StatelessWidget {
  final IconData icon;
  final String? title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Locale? forcedLocale;

  const NewslyEmptyState({
    super.key,
    this.icon = Icons.article,
    this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.forcedLocale,
  });

  @override
  Widget build(BuildContext context) {
    final Locale locale = forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color surface =
        isDark ? _StateTokens.darkSurface : _StateTokens.lightSurface;
    final Color onSurface =
        isDark ? _StateTokens.darkOnSurface : _StateTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _StateTokens.darkOnSurfaceVariant
        : _StateTokens.lightOnSurfaceVariant;
    final Color outlineVariant = isDark
        ? _StateTokens.darkOutlineVariant
        : _StateTokens.lightOutlineVariant;
    final Color badgeBg = isDark
        ? _StateTokens.darkSecondaryContainer
        : _StateTokens.lightSecondaryContainer;
    final Color badgeFg =
        isDark ? _StateTokens.darkPrimary : _StateTokens.lightPrimary;

    return Container(
      padding: const EdgeInsets.all(_StateTokens.gutterLg),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(_StateTokens.radiusLg),
        border: Border.all(color: outlineVariant, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _StateTokens.iconBadgeSize,
            height: _StateTokens.iconBadgeSize,
            decoration: BoxDecoration(
              color: badgeBg,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 24, color: badgeFg),
          ),
          const SizedBox(height: _StateTokens.gutter12),
          Text(
            title ?? AppLocalizations.string(locale, 'statesEmptyTitle'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: 16,
              height: isArabic ? 24 / 16 : 22 / 16,
              fontWeight: FontWeight.w600,
              color: onSurface,
            ),
          ),
          const SizedBox(height: _StateTokens.gutterXs),
          Text(
            message ?? AppLocalizations.string(locale, 'statesEmptyBody'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: isArabic ? 15 : 14,
              height: isArabic ? 26 / 15 : 21 / 14,
              fontWeight: FontWeight.w400,
              color: onSurfaceVariant,
            ),
          ),
          if (onAction != null) ...[
            const SizedBox(height: _StateTokens.gutter12),
            ElevatedButton(
              onPressed: onAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: badgeBg,
                foregroundColor: badgeFg,
                elevation: 0,
                shadowColor: Colors.transparent,
                minimumSize: const Size(0, _StateTokens.secondaryButtonHeight),
                padding: const EdgeInsets.symmetric(
                  horizontal: _StateTokens.gutterLg,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(_StateTokens.radiusMd),
                ),
              ),
              child: Text(
                actionLabel ??
                    AppLocalizations.string(locale, 'statesBrowseSources'),
                style: TextStyle(
                  fontFamily: isArabic ? null : 'Inter',
                  fontSize: isArabic ? 12 : 14,
                  height: 18 / (isArabic ? 12 : 14),
                  fontWeight: FontWeight.w600,
                  letterSpacing: isArabic ? 0 : 0.1,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Reusable Error State card matching Stitch, ready for API integration.
class NewslyErrorState extends StatelessWidget {
  final IconData icon;
  final String? title;
  final String? message;
  final String? retryLabel;
  final VoidCallback? onRetry;
  final Locale? forcedLocale;

  const NewslyErrorState({
    super.key,
    this.icon = Icons.wifi_off,
    this.title,
    this.message,
    this.retryLabel,
    this.onRetry,
    this.forcedLocale,
  });

  @override
  Widget build(BuildContext context) {
    final Locale locale = forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color surface =
        isDark ? _StateTokens.darkSurface : _StateTokens.lightSurface;
    final Color onSurface =
        isDark ? _StateTokens.darkOnSurface : _StateTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _StateTokens.darkOnSurfaceVariant
        : _StateTokens.lightOnSurfaceVariant;
    final Color outlineVariant = isDark
        ? _StateTokens.darkOutlineVariant
        : _StateTokens.lightOutlineVariant;
    final Color errorBg = isDark
        ? _StateTokens.darkErrorContainer
        : _StateTokens.lightErrorContainer;
    final Color errorFg = isDark
        ? _StateTokens.darkOnErrorContainer
        : _StateTokens.lightOnErrorContainer;
    final Color buttonBg =
        isDark ? _StateTokens.darkPrimary : _StateTokens.lightPrimary;
    final Color buttonHoverBg =
        isDark ? _StateTokens.darkSecondary : _StateTokens.lightSecondary;
    final Color buttonFg =
        isDark ? _StateTokens.darkOnPrimary : _StateTokens.lightOnPrimary;

    return Container(
      padding: const EdgeInsets.all(_StateTokens.gutterLg),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(_StateTokens.radiusLg),
        border: Border.all(color: outlineVariant, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _StateTokens.iconBadgeSize,
            height: _StateTokens.iconBadgeSize,
            decoration: BoxDecoration(
              color: errorBg,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 24, color: errorFg),
          ),
          const SizedBox(height: _StateTokens.gutter12),
          Text(
            title ?? AppLocalizations.string(locale, 'statesErrorTitle'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: 16,
              height: isArabic ? 24 / 16 : 22 / 16,
              fontWeight: FontWeight.w600,
              color: onSurface,
            ),
          ),
          const SizedBox(height: _StateTokens.gutterXs),
          Text(
            message ?? AppLocalizations.string(locale, 'statesErrorBody'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: isArabic ? 15 : 14,
              height: isArabic ? 26 / 15 : 21 / 14,
              fontWeight: FontWeight.w400,
              color: onSurfaceVariant,
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: _StateTokens.gutter12),
            ElevatedButton(
              onPressed: onRetry,
              style: ButtonStyle(
                minimumSize: const WidgetStatePropertyAll<Size>(
                  Size(0, _StateTokens.primaryButtonHeight),
                ),
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(horizontal: _StateTokens.gutterLg),
                ),
                elevation: const WidgetStatePropertyAll<double>(0),
                shadowColor:
                    const WidgetStatePropertyAll<Color>(Colors.transparent),
                backgroundColor: WidgetStateProperty.resolveWith<Color>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.pressed) ||
                        states.contains(WidgetState.hovered)) {
                      return buttonHoverBg;
                    }
                    return buttonBg;
                  },
                ),
                foregroundColor: WidgetStatePropertyAll<Color>(buttonFg),
                shape: WidgetStatePropertyAll<OutlinedBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(_StateTokens.radiusMd),
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.refresh, size: 18, color: buttonFg),
                  const SizedBox(width: _StateTokens.gutterSm),
                  Text(
                    retryLabel ?? AppLocalizations.string(locale, 'statesRetry'),
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: isArabic ? 12 : 14,
                      height: 18 / (isArabic ? 12 : 14),
                      fontWeight: FontWeight.w600,
                      letterSpacing: isArabic ? 0 : 0.1,
                      color: buttonFg,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
