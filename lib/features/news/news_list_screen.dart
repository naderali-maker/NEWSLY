import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/news_network_image.dart';
import 'package:newsly/core/widgets/state_views.dart';
import 'package:newsly/core/di/news_dependencies_scope.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/features/news/cubit/news_list_cubit.dart';
import 'package:newsly/features/news/news_details_screen.dart';
import 'package:newsly/features/news/search_screen.dart';

/// Design tokens matching the Stitch News List Screen HTML reference.
class _NewsListTokens {
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onAccentOrange = Color(0xFF172B4D);

  // Light tokens
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightTertiaryContainer = Color(0xFFFFEDE3);
  static const Color lightOnTertiaryContainer = Color(0xFF4E2600);
  static const Color lightSurfaceContainer = Color(0xFFF0F3F8);
  static const Color lightOutlineVariant = Color(0xFFE6EAF0);

  // Dark tokens
  static const Color darkBackground = Color(0xFF081423);
  static const Color darkSurface = Color(0xFF111C2C);
  static const Color darkOnSurface = Color(0xFFEBF1FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);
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
  static const double featuredImageHeight = 192.0;
  static const double thumbnailSize = 96.0;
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

/// NEWSLY News List Screen displaying live paginated NewsAPI articles.
class NewsListScreen extends StatefulWidget {
  final String sourceId;
  final String sourceName;
  final String categoryId;
  final Locale? forcedLocale;
  final VoidCallback? onSearchTap;
  final ValueChanged<Article>? onArticleTap;

  const NewsListScreen({
    super.key,
    required this.sourceId,
    required this.sourceName,
    this.categoryId = 'technology',
    this.forcedLocale,
    this.onSearchTap,
    this.onArticleTap,
  });

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  NewsListCubit? _cubit;
  final ScrollController _scrollController = ScrollController();
  String _loadedLanguage = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Locale locale = widget.forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final String language = locale.languageCode == 'ar' ? 'ar' : 'en';

    if (_cubit == null) {
      _cubit = NewsListCubit(
        NewsDependenciesScope.of(context).getArticlesBySource,
      );
      _loadedLanguage = language;
      _cubit!.loadInitial(sourceId: widget.sourceId, language: language);
    } else if (_loadedLanguage != language) {
      _loadedLanguage = language;
      _cubit!.loadInitial(sourceId: widget.sourceId, language: language);
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final ScrollPosition pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 240) {
      _cubit?.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _cubit?.close();
    super.dispose();
  }

  void _openArticle(BuildContext context, Article article) {
    if (widget.onArticleTap != null) {
      widget.onArticleTap!(article);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NewsDetailsScreen(
          article: article,
          categoryId: widget.categoryId,
        ),
      ),
    );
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

    final Color background = isDark
        ? _NewsListTokens.darkBackground
        : _NewsListTokens.lightBackground;
    final Color surface =
        isDark ? _NewsListTokens.darkSurface : _NewsListTokens.lightSurface;
    final Color onSurface =
        isDark ? _NewsListTokens.darkOnSurface : _NewsListTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _NewsListTokens.darkOnSurfaceVariant
        : _NewsListTokens.lightOnSurfaceVariant;
    final Color primaryColor =
        isDark ? _NewsListTokens.accentOrange : _NewsListTokens.lightPrimary;
    final Color tertiaryContainer = isDark
        ? _NewsListTokens.darkTertiaryContainer
        : _NewsListTokens.lightTertiaryContainer;
    final Color onTertiaryContainer = isDark
        ? _NewsListTokens.darkOnTertiaryContainer
        : _NewsListTokens.lightOnTertiaryContainer;
    final Color surfaceContainer = isDark
        ? _NewsListTokens.darkSurfaceContainer
        : _NewsListTokens.lightSurfaceContainer;
    final Color outlineVariant = isDark
        ? _NewsListTokens.darkOutlineVariant
        : _NewsListTokens.lightOutlineVariant;

    final String categoryKey =
        _categoryTitleKeys[widget.categoryId.toLowerCase()] ??
            'categoryTechnology';
    final String categoryLabel = AppLocalizations.string(locale, categoryKey);

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _NewsListTokens.maxContentWidth,
            ),
            child: Column(
              children: [
                _NewsListAppBar(
                  sourceName: widget.sourceName,
                  categoryLabel: categoryLabel,
                  backLabel:
                      AppLocalizations.string(locale, 'newsBackToSources'),
                  searchLabel:
                      AppLocalizations.string(locale, 'newsSearchSource'),
                  isArabic: isArabic,
                  isRtl: isRtl,
                  background: background,
                  surface: surface,
                  onSurface: onSurface,
                  onSurfaceVariant: onSurfaceVariant,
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
                  child: BlocBuilder<NewsListCubit, NewsListState>(
                    bloc: _cubit,
                    builder: (BuildContext context, NewsListState state) {
                      if (state is NewsListInitial ||
                          state is NewsListLoading) {
                        return const SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterLg,
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterXl,
                          ),
                          child: NewslyLoadingState(
                            articleSkeletonCount: 2,
                            sourceSkeletonCount: 1,
                          ),
                        );
                      }

                      if (state is NewsListEmpty) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterLg,
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterXl,
                          ),
                          child: NewslyEmptyState(
                            forcedLocale: widget.forcedLocale,
                            onAction: () => Navigator.of(context).maybePop(),
                          ),
                        );
                      }

                      if (state is NewsListError) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterLg,
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterXl,
                          ),
                          child: NewslyErrorState(
                            forcedLocale: widget.forcedLocale,
                            message: state.message,
                            onRetry: () => _cubit?.refresh(),
                          ),
                        );
                      }

                      final NewsListLoaded loaded = state as NewsListLoaded;
                      final Article featuredArticle = loaded.articles.first;
                      final List<Article> latestArticles =
                          loaded.articles.sublist(1);

                      return RefreshIndicator(
                        color: _NewsListTokens.accentOrange,
                        onRefresh: () => _cubit!.refresh(),
                        child: ListView(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          padding: const EdgeInsets.fromLTRB(
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterLg,
                            _NewsListTokens.pageMargin,
                            _NewsListTokens.gutterXl,
                          ),
                          children: [
                            _FeaturedArticleCard(
                              article: featuredArticle,
                              featuredLabel: AppLocalizations.string(
                                locale,
                                'newsFeatured',
                              ),
                              isArabic: isArabic,
                              surface: surface,
                              surfaceContainer: surfaceContainer,
                              onSurface: onSurface,
                              onSurfaceVariant: onSurfaceVariant,
                              tertiaryContainer: tertiaryContainer,
                              onTertiaryContainer: onTertiaryContainer,
                              outlineVariant: outlineVariant,
                              onTap: () =>
                                  _openArticle(context, featuredArticle),
                            ),
                            if (latestArticles.isNotEmpty) ...[
                              const SizedBox(height: _NewsListTokens.gutterLg),
                              Text(
                                AppLocalizations.string(
                                  locale,
                                  'newsLatestStories',
                                ),
                                style: TextStyle(
                                  fontFamily: isArabic ? null : 'Inter',
                                  fontSize: isArabic ? 16 : 18,
                                  height: 24 / (isArabic ? 16 : 18),
                                  fontWeight: isArabic
                                      ? FontWeight.w600
                                      : FontWeight.w700,
                                  letterSpacing: isArabic ? 0 : -0.1,
                                  color: onSurface,
                                ),
                              ),
                              const SizedBox(height: _NewsListTokens.gutter12),
                              for (int i = 0; i < latestArticles.length; i++) ...[
                                if (i > 0)
                                  const SizedBox(
                                    height: _NewsListTokens.gutter12,
                                  ),
                                _StandardArticleCard(
                                  article: latestArticles[i],
                                  isArabic: isArabic,
                                  surface: surface,
                                  surfaceContainer: surfaceContainer,
                                  onSurface: onSurface,
                                  onSurfaceVariant: onSurfaceVariant,
                                  primaryColor: primaryColor,
                                  tertiaryContainer: tertiaryContainer,
                                  outlineVariant: outlineVariant,
                                  onTap: () => _openArticle(
                                    context,
                                    latestArticles[i],
                                  ),
                                ),
                              ],
                            ],
                            if (loaded.isLoadingMore) ...[
                              const SizedBox(height: _NewsListTokens.gutterMd),
                              const Center(
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: _NewsListTokens.accentOrange,
                                  ),
                                ),
                              ),
                            ] else if (loaded.hasMore) ...[
                              const SizedBox(height: _NewsListTokens.gutterMd),
                              Center(
                                child: TextButton(
                                  onPressed: () => _cubit?.loadMore(),
                                  child: Text(
                                    AppLocalizations.string(locale, 'loadMore'),
                                    style: TextStyle(
                                      fontFamily: isArabic ? null : 'Inter',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: primaryColor,
                                    ),
                                  ),
                                ),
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

class _NewsListAppBar extends StatelessWidget {
  final String sourceName;
  final String categoryLabel;
  final String backLabel;
  final String searchLabel;
  final bool isArabic;
  final bool isRtl;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback onBackTap;
  final VoidCallback? onSearchTap;

  const _NewsListAppBar({
    required this.sourceName,
    required this.categoryLabel,
    required this.backLabel,
    required this.searchLabel,
    required this.isArabic,
    required this.isRtl,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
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
        horizontal: _NewsListTokens.pageMargin,
        vertical: _NewsListTokens.gutter12,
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
                horizontal: _NewsListTokens.gutterSm,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    sourceName,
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
                  Text(
                    categoryLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
            width: _NewsListTokens.iconButtonSize,
            height: _NewsListTokens.iconButtonSize,
            child: Icon(icon, size: 20, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _FeaturedArticleCard extends StatefulWidget {
  final Article article;
  final String featuredLabel;
  final bool isArabic;
  final Color surface;
  final Color surfaceContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color outlineVariant;
  final VoidCallback onTap;

  const _FeaturedArticleCard({
    required this.article,
    required this.featuredLabel,
    required this.isArabic,
    required this.surface,
    required this.surfaceContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.outlineVariant,
    required this.onTap,
  });

  @override
  State<_FeaturedArticleCard> createState() => _FeaturedArticleCardState();
}

class _FeaturedArticleCardState extends State<_FeaturedArticleCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    final Article article = widget.article;
    final String dateText =
        formatArticleDate(article.publishedAt, isArabic: widget.isArabic);

    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_NewsListTokens.radiusLg),
        side: BorderSide(
          color: _isHighlighted
              ? _NewsListTokens.accentOrange
              : widget.outlineVariant,
          width: 1,
        ),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: _NewsListTokens.featuredImageHeight,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  NewsNetworkImage(
                    imageUrl: article.imageUrl,
                    fit: BoxFit.cover,
                    placeholderColor: widget.surfaceContainer,
                    iconColor: widget.onSurfaceVariant,
                    iconSize: 48,
                  ),
                  PositionedDirectional(
                    top: _NewsListTokens.gutter12,
                    start: _NewsListTokens.gutter12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: _NewsListTokens.gutterSm,
                        vertical: _NewsListTokens.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: _NewsListTokens.accentOrange,
                        borderRadius: BorderRadius.circular(
                          _NewsListTokens.radiusSm,
                        ),
                      ),
                      child: Text(
                        widget.featuredLabel,
                        style: TextStyle(
                          fontFamily: widget.isArabic ? null : 'Inter',
                          fontSize: 12,
                          height: widget.isArabic ? 18 / 12 : 14 / 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: widget.isArabic ? 0 : 0.3,
                          color: _NewsListTokens.onAccentOrange,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(_NewsListTokens.gutterMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: _NewsListTokens.gutterSm,
                            vertical: _NewsListTokens.gutterXs,
                          ),
                          decoration: BoxDecoration(
                            color: widget.tertiaryContainer,
                            borderRadius: BorderRadius.circular(
                              _NewsListTokens.radiusSm,
                            ),
                          ),
                          child: Text(
                            article.sourceName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              height: 16 / 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                              color: widget.onTertiaryContainer,
                            ),
                          ),
                        ),
                      ),
                      if (dateText.isNotEmpty) ...[
                        const SizedBox(width: _NewsListTokens.gutterSm),
                        Text(
                          dateText,
                          style: TextStyle(
                            fontFamily: widget.isArabic ? null : 'Inter',
                            fontSize: 12,
                            height: widget.isArabic ? 16 / 12 : 14 / 12,
                            fontWeight: FontWeight.w500,
                            letterSpacing: widget.isArabic ? 0 : 0.3,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: widget.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: _NewsListTokens.gutterSm),
                  Text(
                    article.title,
                    style: TextStyle(
                      fontFamily: widget.isArabic ? null : 'Inter',
                      fontSize: widget.isArabic ? 22 : 20,
                      height: widget.isArabic ? 32 / 22 : 26 / 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: widget.isArabic ? 0 : -0.2,
                      color: widget.onSurface,
                    ),
                  ),
                  if ((article.description?.trim().isNotEmpty ?? false)) ...[
                    const SizedBox(height: _NewsListTokens.gutterSm),
                    Text(
                      article.description!.trim(),
                      maxLines: 2,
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
          ],
        ),
      ),
    );
  }
}

class _StandardArticleCard extends StatefulWidget {
  final Article article;
  final bool isArabic;
  final Color surface;
  final Color surfaceContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color primaryColor;
  final Color tertiaryContainer;
  final Color outlineVariant;
  final VoidCallback onTap;

  const _StandardArticleCard({
    required this.article,
    required this.isArabic,
    required this.surface,
    required this.surfaceContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.primaryColor,
    required this.tertiaryContainer,
    required this.outlineVariant,
    required this.onTap,
  });

  @override
  State<_StandardArticleCard> createState() => _StandardArticleCardState();
}

class _StandardArticleCardState extends State<_StandardArticleCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    final Article article = widget.article;
    final String dateText =
        formatArticleDate(article.publishedAt, isArabic: widget.isArabic);

    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_NewsListTokens.radiusLg),
        side: BorderSide(
          color: _isHighlighted
              ? _NewsListTokens.accentOrange
              : widget.outlineVariant,
          width: 1,
        ),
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
          padding: const EdgeInsets.all(_NewsListTokens.gutter12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(_NewsListTokens.radiusMd),
                child: NewsNetworkImage(
                  imageUrl: article.imageUrl,
                  width: _NewsListTokens.thumbnailSize,
                  height: _NewsListTokens.thumbnailSize,
                  fit: BoxFit.cover,
                  placeholderColor: widget.surfaceContainer,
                  iconColor: widget.onSurfaceVariant,
                  iconSize: 28,
                ),
              ),
              const SizedBox(width: _NewsListTokens.gutter12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            article.sourceName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: widget.isArabic ? null : 'Inter',
                              fontSize: 12,
                              height: widget.isArabic ? 18 / 12 : 14 / 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: widget.isArabic ? 0 : 0.3,
                              color: widget.primaryColor,
                            ),
                          ),
                        ),
                        if (dateText.isNotEmpty) ...[
                          const SizedBox(width: _NewsListTokens.gutterXs),
                          Text(
                            dateText,
                            style: TextStyle(
                              fontFamily: widget.isArabic ? null : 'Inter',
                              fontSize: 12,
                              height: widget.isArabic ? 18 / 12 : 14 / 12,
                              fontWeight: widget.isArabic
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              letterSpacing: widget.isArabic ? 0 : 0.3,
                              fontFeatures: const [FontFeature.tabularFigures()],
                              color: widget.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: _NewsListTokens.gutterXs),
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: widget.isArabic ? null : 'Inter',
                        fontSize: 16,
                        height: widget.isArabic ? 24 / 16 : 22 / 16,
                        fontWeight: FontWeight.w600,
                        color: widget.onSurface,
                      ),
                    ),
                    if ((article.description?.trim().isNotEmpty ?? false)) ...[
                      const SizedBox(height: _NewsListTokens.gutterXs),
                      Text(
                        article.description!.trim(),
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
            ],
          ),
        ),
      ),
    );
  }
}
