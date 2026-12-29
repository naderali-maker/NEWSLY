import 'package:flutter/material.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/state_views.dart';

/// Preview screen demonstrating all three Stitch system states
/// (Loading, Empty, and Error) with static/demo triggers only.
class SystemStatesScreen extends StatelessWidget {
  final Locale? forcedLocale;
  final VoidCallback? onBrowseSourcesTap;
  final VoidCallback? onRetryTap;

  const SystemStatesScreen({
    super.key,
    this.forcedLocale,
    this.onBrowseSourcesTap,
    this.onRetryTap,
  });

  @override
  Widget build(BuildContext context) {
    final Locale locale = forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';
    final TextDirection textDirection =
        isArabic ? TextDirection.rtl : Directionality.of(context);
    final bool isRtl = textDirection == TextDirection.rtl;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color background =
        isDark ? const Color(0xFF081423) : const Color(0xFFF7F8FA);
    final Color surface =
        isDark ? const Color(0xFF111C2C) : const Color(0xFFFFFFFF);
    final Color onSurface =
        isDark ? const Color(0xFFEBF1FF) : const Color(0xFF172B4D);
    final Color onSurfaceVariant =
        isDark ? const Color(0xFFA1ACC1) : const Color(0xFF545F72);
    final Color surfaceContainer =
        isDark ? const Color(0xFF152030) : const Color(0xFFF0F3F8);
    final Color outlineVariant =
        isDark ? const Color(0xFF263142) : const Color(0xFFE6EAF0);

    final TextStyle sectionTitleStyle = TextStyle(
      fontFamily: isArabic ? null : 'Inter',
      fontSize: 16,
      height: isArabic ? 24 / 16 : 22 / 16,
      fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
      color: onSurface,
    );

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 393.0),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: background,
                    border: Border(
                      bottom: BorderSide(color: outlineVariant, width: 1),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Semantics(
                        button: true,
                        label: AppLocalizations.string(locale, 'statesBack'),
                        child: Material(
                          color: surface,
                          shape: CircleBorder(
                            side: BorderSide(color: outlineVariant, width: 1),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.of(context).maybePop(),
                            hoverColor: surfaceContainer,
                            splashColor: surfaceContainer,
                            child: SizedBox(
                              width: 44,
                              height: 44,
                              child: Icon(
                                isRtl ? Icons.arrow_forward : Icons.arrow_back,
                                size: 20,
                                color: onSurface,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          AppLocalizations.string(locale, 'statesTitle'),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: isArabic ? null : 'Inter',
                            fontSize: isArabic ? 16 : 18,
                            height: 24 / (isArabic ? 16 : 18),
                            fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
                            letterSpacing: isArabic ? 0 : -0.1,
                            color: onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 44),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.string(
                                locale,
                                'statesLoadingHeading',
                              ),
                              style: sectionTitleStyle,
                            ),
                            Text(
                              AppLocalizations.string(
                                locale,
                                'statesFetchingFeed',
                              ),
                              style: TextStyle(
                                fontFamily: isArabic ? null : 'Inter',
                                fontSize: 12,
                                height: isArabic ? 18 / 12 : 14 / 12,
                                fontWeight: isArabic ? FontWeight.w600 : FontWeight.w500,
                                letterSpacing: isArabic ? 0 : 0.3,
                                color: onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const NewslyLoadingState(
                          articleSkeletonCount: 1,
                          sourceSkeletonCount: 1,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          AppLocalizations.string(locale, 'statesEmptyHeading'),
                          style: sectionTitleStyle,
                        ),
                        const SizedBox(height: 12),
                        NewslyEmptyState(
                          forcedLocale: forcedLocale,
                          onAction: onBrowseSourcesTap ??
                              () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      AppLocalizations.string(
                                        locale,
                                        'statesBrowseTriggered',
                                      ),
                                    ),
                                  ),
                                );
                              },
                        ),
                        const SizedBox(height: 24),
                        Text(
                          AppLocalizations.string(locale, 'statesErrorHeading'),
                          style: sectionTitleStyle,
                        ),
                        const SizedBox(height: 12),
                        NewslyErrorState(
                          forcedLocale: forcedLocale,
                          onRetry: onRetryTap ??
                              () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      AppLocalizations.string(
                                        locale,
                                        'statesRetryTriggered',
                                      ),
                                    ),
                                  ),
                                );
                              },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (forcedLocale != null) {
      return Directionality(
        textDirection: textDirection,
        child: scaffold,
      );
    }
    return scaffold;
  }
}
