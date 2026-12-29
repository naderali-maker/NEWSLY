import 'package:flutter/material.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/news_network_image.dart';
import 'package:newsly/domain/entities/article.dart';

/// Design tokens matching the Stitch News Details Screen HTML reference.
class _DetailsTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onAccentOrange = Color(0xFF172B4D);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Light tokens
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightSecondary = Color(0xFF243B5A);
  static const Color lightSecondaryContainer = Color(0xFFEBF1FF);
  static const Color lightSurfaceContainer = Color(0xFFF0F3F8);
  static const Color lightOutlineVariant = Color(0xFFE6EAF0);

  // Dark tokens
  static const Color darkBackground = Color(0xFF081423);
  static const Color darkSurface = Color(0xFF111C2C);
  static const Color darkOnSurface = Color(0xFFEBF1FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);
  static const Color darkPrimaryContainer = Color(0xFF243B5A);
  static const Color darkOnPrimaryContainer = Color(0xFFD7E2FF);
  static const Color darkSurfaceContainer = Color(0xFF152030);
  static const Color darkOutlineVariant = Color(0xFF263142);

  static const double maxContentWidth = 393.0;
  static const double pageMargin = 20.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double iconButtonSize = 44.0;
  static const double coverImageHeight = 240.0;
  static const double avatarSize = 32.0;
  static const double buttonMinHeight = 48.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
}

const Map<String, String> _categoryTitleKeys = {
  'general': 'categoryGeneral',
  'business': 'categoryBusiness',
  'entertainment': 'categoryEntertainment',
  'health': 'categoryHealth',
  'science': 'categoryScience',
  'sports': 'categorySports',
  'technology': 'categoryTechnology',
};

String _deriveInitials(String name) {
  final List<String> parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((String part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) return 'N';
  if (parts.length == 1) {
    final String word = parts.first;
    final List<String> caps = word
        .split('')
        .where((String c) => c.toUpperCase() == c && c.toLowerCase() != c)
        .toList();
    if (caps.length >= 2) {
      return '${caps[0]}${caps[1]}';
    }
    return word.length >= 2
        ? word.substring(0, 2).toUpperCase()
        : word.toUpperCase();
  }
  return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
}

/// Removes NewsAPI's trailing `[+1234 chars]` truncation marker when present.
String _cleanArticleContent(String? content) {
  if (content == null) return '';
  final String cleaned =
  content.replaceAll(RegExp(r'\s*\[\+\d+\s*chars\]\s*$'), '').trim();
  final bool hasLetters = RegExp(r'[a-zA-Z\u0600-\u06FF]').hasMatch(cleaned);
  if (!hasLetters) return '';
  return cleaned;
}

String _estimateReadTime(Article article, {required bool isArabic}) {
  final String combined = '${article.description ?? ''} ${article.content ?? ''}';
  final int words =
      combined.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
  final int minutes = (words / 180).ceil().clamp(1, 15);
  return isArabic ? '$minutes دقائق قراءة' : '$minutes min read';
}

/// NEWSLY News Details Screen matching the Stitch editorial article view.
class NewsDetailsScreen extends StatelessWidget {
  final Article article;
  final String categoryId;
  final Locale? forcedLocale;
  final VoidCallback? onShareTap;
  final ValueChanged<String>? onOpenArticle;

  const NewsDetailsScreen({
    super.key,
    required this.article,
    this.categoryId = 'technology',
    this.forcedLocale,
    this.onShareTap,
    this.onOpenArticle,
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

    final Color background = isDark
        ? _DetailsTokens.darkBackground
        : _DetailsTokens.lightBackground;
    final Color surface =
        isDark ? _DetailsTokens.darkSurface : _DetailsTokens.lightSurface;
    final Color onSurface =
        isDark ? _DetailsTokens.darkOnSurface : _DetailsTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _DetailsTokens.darkOnSurfaceVariant
        : _DetailsTokens.lightOnSurfaceVariant;
    final Color sourceNameColor =
        isDark ? _DetailsTokens.accentOrange : _DetailsTokens.lightPrimary;
    final Color ctaBg =
        isDark ? _DetailsTokens.accentOrange : _DetailsTokens.lightPrimary;
    final Color ctaHoverBg = isDark
        ? _DetailsTokens.accentOrange.withValues(alpha: 0.9)
        : _DetailsTokens.lightSecondary;
    final Color ctaFg =
        isDark ? _DetailsTokens.onAccentOrange : _DetailsTokens.lightOnPrimary;
    final Color surfaceContainer = isDark
        ? _DetailsTokens.darkSurfaceContainer
        : _DetailsTokens.lightSurfaceContainer;
    final Color outlineVariant = isDark
        ? _DetailsTokens.darkOutlineVariant
        : _DetailsTokens.lightOutlineVariant;
    final Color avatarBg = isDark
        ? _DetailsTokens.darkPrimaryContainer
        : (isArabic
            ? _DetailsTokens.lightSecondaryContainer
            : _DetailsTokens.primaryNavy);
    final Color avatarFg = isDark
        ? _DetailsTokens.darkOnPrimaryContainer
        : (isArabic ? _DetailsTokens.lightPrimary : _DetailsTokens.onPrimary);

    final String categoryKey =
        _categoryTitleKeys[categoryId.toLowerCase()] ?? 'categoryTechnology';
    final String categoryLabel = AppLocalizations.string(locale, categoryKey);
    final String initials = _deriveInitials(article.sourceName);
    final String formattedDate =
        formatArticleDate(article.publishedAt, isArabic: isArabic);
    final String readTime = _estimateReadTime(article, isArabic: isArabic);
    final String metaLine =
        formattedDate.isNotEmpty ? '$formattedDate · $readTime' : readTime;
    final String authorText = (article.author?.trim().isNotEmpty ?? false)
        ? article.author!.trim()
        : AppLocalizations.string(locale, 'unknownAuthor');
    final String description = article.description?.trim() ?? '';
    final String cleanedContent = _cleanArticleContent(article.content);

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _DetailsTokens.maxContentWidth,
            ),
            child: Column(
              children: [
                _DetailsAppBar(
                  categoryLabel: categoryLabel,
                  backLabel: AppLocalizations.string(locale, 'detailsBack'),
                  shareLabel: AppLocalizations.string(locale, 'detailsShare'),
                  isArabic: isArabic,
                  isRtl: isRtl,
                  background: background,
                  surface: surface,
                  onSurface: onSurface,
                  onSurfaceVariant: onSurfaceVariant,
                  outlineVariant: outlineVariant,
                  surfaceContainer: surfaceContainer,
                  onBackTap: () => Navigator.of(context).maybePop(),
                  onShareTap: () {
                    if (onShareTap != null) {
                      onShareTap!();
                      return;
                    }
                    final String hint =
                        AppLocalizations.string(locale, 'detailsShareHint');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$hint ${article.url}'),
                      ),
                    );
                  },
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        NewsNetworkImage(
                          imageUrl: article.imageUrl,
                          width: double.infinity,
                          height: _DetailsTokens.coverImageHeight,
                          placeholderColor: surfaceContainer,
                          iconColor: onSurfaceVariant,
                          iconSize: 56,
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            _DetailsTokens.pageMargin,
                            _DetailsTokens.gutterLg,
                            _DetailsTokens.pageMargin,
                            _DetailsTokens.gutterLg,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: _DetailsTokens.avatarSize,
                                          height: _DetailsTokens.avatarSize,
                                          decoration: BoxDecoration(
                                            color: avatarBg,
                                            borderRadius: BorderRadius.circular(
                                              _DetailsTokens.radiusSm,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            initials,
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: 12,
                                              height: 16 / 12,
                                              fontWeight: FontWeight.w700,
                                              color: avatarFg,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: _DetailsTokens.gutterSm,
                                        ),
                                        Flexible(
                                          child: Text(
                                            article.sourceName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontFamily:
                                                  isArabic ? null : 'Inter',
                                              fontSize: isArabic ? 12 : 14,
                                              height: 18 / (isArabic ? 12 : 14),
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: isArabic ? 0 : 0.1,
                                              color: sourceNameColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: _DetailsTokens.gutterSm),
                                  Text(
                                    metaLine,
                                    style: TextStyle(
                                      fontFamily: isArabic ? null : 'Inter',
                                      fontSize: 12,
                                      height: isArabic ? 18 / 12 : 14 / 12,
                                      fontWeight: isArabic
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      letterSpacing: isArabic ? 0 : 0.3,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                      color: onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: _DetailsTokens.gutterMd),
                              Text(
                                article.title,
                                style: TextStyle(
                                  fontFamily: isArabic ? null : 'Inter',
                                  fontSize: isArabic ? 22 : 24,
                                  height: isArabic ? 32 / 22 : 30 / 24,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: isArabic ? 0 : -0.3,
                                  color: onSurface,
                                ),
                              ),
                              const SizedBox(height: _DetailsTokens.gutterMd),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.only(
                                  bottom: _DetailsTokens.gutter12,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: outlineVariant,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            '${AppLocalizations.string(locale, 'detailsBy')} ',
                                        style: TextStyle(
                                          fontFamily: isArabic ? null : 'Inter',
                                          fontSize: isArabic ? 15 : 14,
                                          height: isArabic ? 26 / 15 : 21 / 14,
                                          fontWeight: FontWeight.w400,
                                          color: onSurfaceVariant,
                                        ),
                                      ),
                                      TextSpan(
                                        text: authorText,
                                        style: TextStyle(
                                          fontFamily: isArabic ? null : 'Inter',
                                          fontSize: isArabic ? 15 : 14,
                                          height: isArabic ? 26 / 15 : 21 / 14,
                                          fontWeight: FontWeight.w600,
                                          color: onSurface,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (description.isNotEmpty) ...[
                                const SizedBox(height: _DetailsTokens.gutterMd),
                                Text(
                                  description,
                                  style: TextStyle(
                                    fontFamily: isArabic ? null : 'Inter',
                                    fontSize: 16,
                                    height: isArabic ? 24 / 16 : 22 / 16,
                                    fontWeight: FontWeight.w600,
                                    color: onSurface,
                                  ),
                                ),
                              ],
                              if (cleanedContent.isNotEmpty &&
                                  cleanedContent != description) ...[
                                const SizedBox(height: _DetailsTokens.gutterMd),
                                Text(
                                  cleanedContent,
                                  style: TextStyle(
                                    fontFamily: isArabic ? null : 'Inter',
                                    fontSize: isArabic ? 15 : 16,
                                    height: 26 / (isArabic ? 15 : 16),
                                    fontWeight: FontWeight.w400,
                                    color: onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                _StickyBottomCta(
                  label: AppLocalizations.string(
                    locale,
                    'detailsReadFullArticle',
                  ),
                  isArabic: isArabic,
                  surface: surface,
                  outlineVariant: outlineVariant,
                  buttonBg: ctaBg,
                  buttonHoverBg: ctaHoverBg,
                  buttonFg: ctaFg,
                  onPressed: () {
                    if (onOpenArticle != null) {
                      onOpenArticle!(article.url);
                      return;
                    }
                    final String hint = AppLocalizations.string(
                      locale,
                      'detailsOpenArticleHint',
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$hint ${article.url}'),
                      ),
                    );
                  },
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

class _DetailsAppBar extends StatelessWidget {
  final String categoryLabel;
  final String backLabel;
  final String shareLabel;
  final bool isArabic;
  final bool isRtl;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback onBackTap;
  final VoidCallback onShareTap;

  const _DetailsAppBar({
    required this.categoryLabel,
    required this.backLabel,
    required this.shareLabel,
    required this.isArabic,
    required this.isRtl,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outlineVariant,
    required this.surfaceContainer,
    required this.onBackTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: background,
        border: Border(
          bottom: BorderSide(color: outlineVariant, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: _DetailsTokens.pageMargin,
        vertical: _DetailsTokens.gutter12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleActionButton(
            icon: isRtl ? Icons.arrow_forward : Icons.arrow_back,
            semanticLabel: backLabel,
            surface: surface,
            iconColor: onSurface,
            outlineVariant: outlineVariant,
            surfaceContainer: surfaceContainer,
            onTap: onBackTap,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _DetailsTokens.gutterSm,
              ),
              child: Text(
                categoryLabel,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: isArabic ? null : 'Inter',
                  fontSize: 12,
                  height: isArabic ? 18 / 12 : 16 / 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: isArabic ? 0 : 0.2,
                  color: onSurfaceVariant,
                ),
              ),
            ),
          ),
          _CircleActionButton(
            icon: Icons.share,
            semanticLabel: shareLabel,
            surface: surface,
            iconColor: onSurface,
            outlineVariant: outlineVariant,
            surfaceContainer: surfaceContainer,
            onTap: onShareTap,
          ),
        ],
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final Color surface;
  final Color iconColor;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    required this.semanticLabel,
    required this.surface,
    required this.iconColor,
    required this.outlineVariant,
    required this.surfaceContainer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: surface,
        shape: CircleBorder(
          side: BorderSide(color: outlineVariant, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          hoverColor: surfaceContainer,
          splashColor: surfaceContainer,
          child: SizedBox(
            width: _DetailsTokens.iconButtonSize,
            height: _DetailsTokens.iconButtonSize,
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _StickyBottomCta extends StatelessWidget {
  final String label;
  final bool isArabic;
  final Color surface;
  final Color outlineVariant;
  final Color buttonBg;
  final Color buttonHoverBg;
  final Color buttonFg;
  final VoidCallback onPressed;

  const _StickyBottomCta({
    required this.label,
    required this.isArabic,
    required this.surface,
    required this.outlineVariant,
    required this.buttonBg,
    required this.buttonHoverBg,
    required this.buttonFg,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surface,
        border: Border(
          top: BorderSide(color: outlineVariant, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _DetailsTokens.pageMargin,
            vertical: _DetailsTokens.gutter12,
          ),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ButtonStyle(
                minimumSize: const WidgetStatePropertyAll<Size>(
                  Size(double.infinity, _DetailsTokens.buttonMinHeight),
                ),
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(
                    horizontal: _DetailsTokens.gutterLg,
                    vertical: _DetailsTokens.gutter12,
                  ),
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
                    borderRadius: BorderRadius.circular(
                      _DetailsTokens.radiusMd,
                    ),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: isArabic ? 12 : 14,
                      height: 18 / (isArabic ? 12 : 14),
                      fontWeight: FontWeight.w600,
                      letterSpacing: isArabic ? 0 : 0.1,
                      color: buttonFg,
                    ),
                  ),
                  const SizedBox(width: _DetailsTokens.gutterSm),
                  Icon(Icons.open_in_new, size: 18, color: buttonFg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
