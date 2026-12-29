import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/state_views.dart';
import 'package:newsly/core/di/news_dependencies_scope.dart';
import 'package:newsly/domain/entities/news_source.dart';
import 'package:newsly/features/news/news_list_screen.dart';
import 'package:newsly/features/news/search_screen.dart';
import 'package:newsly/features/sources/cubit/sources_cubit.dart';

/// Design tokens matching the Stitch Sources Screen HTML reference.
class _SourcesTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color secondaryNavy = Color(0xFF243B5A);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Light tokens
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightSecondaryContainer = Color(0xFFEBF1FF);
  static const Color lightTertiaryContainer = Color(0xFFFFEDE3);
  static const Color lightOnTertiaryContainer = Color(0xFF4E2600);
  static const Color lightSurfaceContainer = Color(0xFFF0F3F8);
  static const Color lightOutlineVariant = Color(0xFFE6EAF0);

  // Dark tokens
  static const Color darkBackground = Color(0xFF081423);
  static const Color darkSurface = Color(0xFF111C2C);
  static const Color darkOnSurface = Color(0xFFEBF1FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);
  static const Color darkPrimary = Color(0xFFB4C7F1);
  static const Color darkSecondaryContainer = Color(0xFF1D3052);
  static const Color darkTertiaryContainer = Color(0xFF4E2600);
  static const Color darkOnTertiaryContainer = Color(0xFFFFDCC4);
  static const Color darkSurfaceContainer = Color(0xFF152030);
  static const Color darkOutlineVariant = Color(0xFF263142);

  static const double maxContentWidth = 393.0;
  static const double pageMargin = 20.0;
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double gutterXl = 32.0;
  static const double iconButtonSize = 44.0;
  static const double avatarSize = 48.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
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

String _sourceInitials(String name) {
  final List<String> parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((String p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return 'N';
  if (parts.length == 1) {
    final String word = parts.first;
    final List<String> caps = word
        .split('')
        .where((String c) => c.toUpperCase() == c && c.toLowerCase() != c)
        .toList();
    if (caps.length >= 2) return '${caps[0]}${caps[1]}';
    return word.length >= 2
        ? word.substring(0, 2).toUpperCase()
        : word.toUpperCase();
  }
  return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
}

/// NEWSLY Sources Screen displaying live NewsAPI publishers for a category.
class SourcesScreen extends StatefulWidget {
  final String categoryId;
  final Locale? forcedLocale;
  final VoidCallback? onSearchTap;
  final ValueChanged<NewsSource>? onSourceTap;

  const SourcesScreen({
    super.key,
    this.categoryId = 'technology',
    this.forcedLocale,
    this.onSearchTap,
    this.onSourceTap,
  });

  @override
  State<SourcesScreen> createState() => _SourcesScreenState();
}

class _SourcesScreenState extends State<SourcesScreen> {
  SourcesCubit? _cubit;
  String _loadedLanguage = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Locale locale = widget.forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final String language = locale.languageCode == 'ar' ? 'ar' : 'en';

    if (_cubit == null) {
      _cubit = SourcesCubit(NewsDependenciesScope.of(context).getSources);
      _loadedLanguage = language;
      _cubit!.loadSources(
        category: widget.categoryId.toLowerCase(),
        language: language,
      );
    } else if (_loadedLanguage != language) {
      _loadedLanguage = language;
      _cubit!.loadSources(
        category: widget.categoryId.toLowerCase(),
        language: language,
      );
    }
  }

  @override
  void dispose() {
    _cubit?.close();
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
    final bool isRtl = textDirection == TextDirection.rtl;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color background =
        isDark ? _SourcesTokens.darkBackground : _SourcesTokens.lightBackground;
    final Color surface =
        isDark ? _SourcesTokens.darkSurface : _SourcesTokens.lightSurface;
    final Color onSurface =
        isDark ? _SourcesTokens.darkOnSurface : _SourcesTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _SourcesTokens.darkOnSurfaceVariant
        : _SourcesTokens.lightOnSurfaceVariant;
    final Color primaryColor =
        isDark ? _SourcesTokens.darkPrimary : _SourcesTokens.lightPrimary;
    final Color secondaryContainer = isDark
        ? _SourcesTokens.darkSecondaryContainer
        : _SourcesTokens.lightSecondaryContainer;
    final Color tertiaryContainer = isDark
        ? _SourcesTokens.darkTertiaryContainer
        : _SourcesTokens.lightTertiaryContainer;
    final Color onTertiaryContainer = isDark
        ? _SourcesTokens.darkOnTertiaryContainer
        : _SourcesTokens.lightOnTertiaryContainer;
    final Color surfaceContainer = isDark
        ? _SourcesTokens.darkSurfaceContainer
        : _SourcesTokens.lightSurfaceContainer;
    final Color outlineVariant = isDark
        ? _SourcesTokens.darkOutlineVariant
        : _SourcesTokens.lightOutlineVariant;

    final String normalizedId = widget.categoryId.toLowerCase();
    final String titleKey =
        _categoryTitleKeys[normalizedId] ?? 'categoryTechnology';
    final String categoryTitle = AppLocalizations.string(locale, titleKey);

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _SourcesTokens.maxContentWidth,
            ),
            child: Column(
              children: [
                _SourcesAppBar(
                  title: categoryTitle,
                  backLabel:
                      AppLocalizations.string(locale, 'sourcesBackToHome'),
                  searchLabel: AppLocalizations.string(locale, 'sourcesSearch'),
                  isArabic: isArabic,
                  isRtl: isRtl,
                  background: background,
                  surface: surface,
                  onSurface: onSurface,
                  outlineVariant: outlineVariant,
                  surfaceContainer: surfaceContainer,
                  onBackTap: () => Navigator.of(context).maybePop(),
                  onSearchTap: widget.onSearchTap ??
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SearchScreen(),
                          ),
                        );
                      },
                ),
                Expanded(
                  child: BlocBuilder<SourcesCubit, SourcesState>(
                    bloc: _cubit,
                    builder: (BuildContext context, SourcesState state) {
                      if (state is SourcesInitial || state is SourcesLoading) {
                        return const SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterLg,
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterXl,
                          ),
                          child: NewslyLoadingState(
                            articleSkeletonCount: 0,
                            sourceSkeletonCount: 6,
                          ),
                        );
                      }

                      if (state is SourcesEmpty) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterLg,
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterXl,
                          ),
                          child: NewslyEmptyState(
                            forcedLocale: widget.forcedLocale,
                            onAction: () => Navigator.of(context).maybePop(),
                          ),
                        );
                      }

                      if (state is SourcesError) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterLg,
                            _SourcesTokens.pageMargin,
                            _SourcesTokens.gutterXl,
                          ),
                          child: NewslyErrorState(
                            forcedLocale: widget.forcedLocale,
                            message: state.message,
                            onRetry: () => _cubit?.loadSources(
                              category: normalizedId,
                              language: _loadedLanguage,
                            ),
                          ),
                        );
                      }

                      final List<NewsSource> sources =
                          (state as SourcesLoaded).sources;

                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          _SourcesTokens.pageMargin,
                          _SourcesTokens.gutterLg,
                          _SourcesTokens.pageMargin,
                          _SourcesTokens.gutterXl,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    AppLocalizations.string(
                                      locale,
                                      'sourcesSubtitle',
                                    ),
                                    style: TextStyle(
                                      fontFamily: isArabic ? null : 'Inter',
                                      fontSize: isArabic ? 15 : 14,
                                      height: isArabic ? 24 / 15 : 21 / 14,
                                      fontWeight: FontWeight.w400,
                                      color: onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: _SourcesTokens.gutter12),
                                Text(
                                  AppLocalizations.sourcesCount(
                                    locale,
                                    sources.length,
                                  ),
                                  style: TextStyle(
                                    fontFamily: isArabic ? null : 'Inter',
                                    fontSize: 12,
                                    height: isArabic ? 18 / 12 : 14 / 12,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: isArabic ? 0 : 0.3,
                                    color: onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: _SourcesTokens.gutterMd),
                            for (int i = 0; i < sources.length; i++) ...[
                              if (i > 0)
                                const SizedBox(height: _SourcesTokens.gutter12),
                              _SourceCard(
                                source: sources[i],
                                index: i,
                                popularLabel: AppLocalizations.string(
                                  locale,
                                  'sourcesPopular',
                                ),
                                isArabic: isArabic,
                                isRtl: isRtl,
                                surface: surface,
                                onSurface: onSurface,
                                onSurfaceVariant: onSurfaceVariant,
                                primaryColor: primaryColor,
                                secondaryContainer: secondaryContainer,
                                tertiaryContainer: tertiaryContainer,
                                onTertiaryContainer: onTertiaryContainer,
                                outlineVariant: outlineVariant,
                                onTap: () {
                                  if (widget.onSourceTap != null) {
                                    widget.onSourceTap!(sources[i]);
                                    return;
                                  }
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => NewsListScreen(
                                        sourceId: sources[i].id ?? '',
                                        sourceName: sources[i].name,
                                        categoryId: normalizedId,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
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

class _SourcesAppBar extends StatelessWidget {
  final String title;
  final String backLabel;
  final String searchLabel;
  final bool isArabic;
  final bool isRtl;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback onBackTap;
  final VoidCallback? onSearchTap;

  const _SourcesAppBar({
    required this.title,
    required this.backLabel,
    required this.searchLabel,
    required this.isArabic,
    required this.isRtl,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.outlineVariant,
    required this.surfaceContainer,
    required this.onBackTap,
    required this.onSearchTap,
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
        horizontal: _SourcesTokens.pageMargin,
        vertical: _SourcesTokens.gutter12,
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
                horizontal: _SourcesTokens.gutterSm,
              ),
              child: Text(
                title,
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
          ),
          _CircleActionButton(
            icon: Icons.search,
            semanticLabel: searchLabel,
            surface: surface,
            iconColor: onSurface,
            outlineVariant: outlineVariant,
            surfaceContainer: surfaceContainer,
            onTap: onSearchTap ?? () {},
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
            width: _SourcesTokens.iconButtonSize,
            height: _SourcesTokens.iconButtonSize,
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _SourceCard extends StatefulWidget {
  final NewsSource source;
  final int index;
  final String popularLabel;
  final bool isArabic;
  final bool isRtl;
  final Color surface;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color primaryColor;
  final Color secondaryContainer;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color outlineVariant;
  final VoidCallback onTap;

  const _SourceCard({
    required this.source,
    required this.index,
    required this.popularLabel,
    required this.isArabic,
    required this.isRtl,
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.primaryColor,
    required this.secondaryContainer,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.outlineVariant,
    required this.onTap,
  });

  @override
  State<_SourceCard> createState() => _SourceCardState();
}

class _SourceCardState extends State<_SourceCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    final NewsSource source = widget.source;
    final bool isFirst = widget.index == 0;
    final bool isSecond = widget.index == 1;
    final String initials = _sourceInitials(source.name);

    final Color avatarBg = isFirst
        ? _SourcesTokens.primaryNavy
        : isSecond
            ? _SourcesTokens.secondaryNavy
            : widget.secondaryContainer;
    final Color avatarFg =
        (isFirst || isSecond) ? _SourcesTokens.onPrimary : widget.primaryColor;

    final Color borderColor = (isFirst || _isHighlighted)
        ? _SourcesTokens.accentOrange
        : widget.outlineVariant;

    final Color chevronColor =
        isFirst ? widget.primaryColor : widget.onSurfaceVariant;

    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_SourcesTokens.radiusLg),
        side: BorderSide(color: borderColor, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onTap,
        onHighlightChanged: (bool value) {
          if (_isHighlighted != value) {
            setState(() => _isHighlighted = value);
          }
        },
        onHover: (bool value) {
          if (_isHighlighted != value) {
            setState(() => _isHighlighted = value);
          }
        },
        splashColor: widget.tertiaryContainer.withValues(alpha: 0.4),
        highlightColor: widget.tertiaryContainer.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.all(_SourcesTokens.gutterMd),
          child: Row(
            children: [
              Container(
                width: _SourcesTokens.avatarSize,
                height: _SourcesTokens.avatarSize,
                decoration: BoxDecoration(
                  color: avatarBg,
                  borderRadius: BorderRadius.circular(_SourcesTokens.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: initials.length > 2 ? 14 : 16,
                    height: 22 / 16,
                    fontWeight: FontWeight.w700,
                    color: avatarFg,
                  ),
                ),
              ),
              const SizedBox(width: _SourcesTokens.gutter12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            source.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: widget.isArabic ? null : 'Inter',
                              fontSize: 16,
                              height: widget.isArabic ? 24 / 16 : 22 / 16,
                              fontWeight: FontWeight.w600,
                              color: widget.onSurface,
                            ),
                          ),
                        ),
                        if (isFirst) ...[
                          const SizedBox(width: _SourcesTokens.gutterSm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: _SourcesTokens.gutterSm,
                              vertical: _SourcesTokens.gutterXs,
                            ),
                            decoration: BoxDecoration(
                              color: widget.tertiaryContainer,
                              borderRadius: BorderRadius.circular(
                                _SourcesTokens.radiusSm,
                              ),
                            ),
                            child: Text(
                              widget.popularLabel,
                              style: TextStyle(
                                fontFamily: widget.isArabic ? null : 'Inter',
                                fontSize: 12,
                                height: widget.isArabic ? 16 / 12 : 14 / 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: widget.isArabic ? 0 : 0.3,
                                color: widget.onTertiaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if ((source.description?.trim().isNotEmpty ?? false)) ...[
                      const SizedBox(height: _SourcesTokens.gutterXs),
                      Text(
                        source.description!.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: widget.isArabic ? null : 'Inter',
                          fontSize: widget.isArabic ? 15 : 14,
                          height: widget.isArabic ? 26 / 15 : 21 / 14,
                          fontWeight: FontWeight.w400,
                          color: widget.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: _SourcesTokens.gutterSm),
              Icon(
                widget.isRtl ? Icons.chevron_left : Icons.chevron_right,
                size: 20,
                color: chevronColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
