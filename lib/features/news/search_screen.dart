import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/news_network_image.dart';
import 'package:newsly/core/widgets/state_views.dart';
import 'package:newsly/core/di/news_dependencies_scope.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/features/news/cubit/search_cubit.dart';
import 'package:newsly/features/news/news_details_screen.dart';

/// Design tokens matching the Stitch Search Screen HTML reference.
class _SearchTokens {
  static const Color accentOrange = Color(0xFFF4A261);

  // Light tokens
  static const Color lightBackground = Color(0xFFF7F8FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightSecondary = Color(0xFF243B5A);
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
  static const Color darkOnPrimary = Color(0xFF041B3C);
  static const Color darkSecondary = Color(0xFF96ACD1);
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
  static const double searchFieldHeight = 44.0;
  static const double thumbnailSize = 96.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
}

/// NEWSLY Search Screen powered by live NewsAPI `/everything` search.
class SearchScreen extends StatefulWidget {
  final String initialQuery;
  final Locale? forcedLocale;
  final ValueChanged<Article>? onArticleTap;

  const SearchScreen({
    super.key,
    this.initialQuery = '',
    this.forcedLocale,
    this.onArticleTap,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  final ScrollController _scrollController = ScrollController();
  SearchCubit? _cubit;
  String _language = 'en';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _focusNode = FocusNode();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Locale locale = widget.forcedLocale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    _language = locale.languageCode == 'ar' ? 'ar' : 'en';

    if (_cubit == null) {
      _cubit = SearchCubit(NewsDependenciesScope.of(context).searchArticles);
      if (widget.initialQuery.trim().isNotEmpty) {
        _cubit!.onQueryChanged(
          query: widget.initialQuery,
          language: _language,
          immediate: true,
        );
      }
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
    _controller.dispose();
    _focusNode.dispose();
    _cubit?.close();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {});
    _cubit?.onQueryChanged(query: value, language: _language);
  }

  void _onSubmitted(String value) {
    _cubit?.onQueryChanged(query: value, language: _language, immediate: true);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {});
    _cubit?.onQueryChanged(query: '', language: _language);
    _focusNode.requestFocus();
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
          categoryId: 'general',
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

    final Color background =
        isDark ? _SearchTokens.darkBackground : _SearchTokens.lightBackground;
    final Color surface =
        isDark ? _SearchTokens.darkSurface : _SearchTokens.lightSurface;
    final Color onSurface =
        isDark ? _SearchTokens.darkOnSurface : _SearchTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _SearchTokens.darkOnSurfaceVariant
        : _SearchTokens.lightOnSurfaceVariant;
    final Color primaryColor =
        isDark ? _SearchTokens.darkPrimary : _SearchTokens.lightPrimary;
    final Color onPrimaryColor =
        isDark ? _SearchTokens.darkOnPrimary : _SearchTokens.lightOnPrimary;
    final Color secondaryHover =
        isDark ? _SearchTokens.darkSecondary : _SearchTokens.lightSecondary;
    final Color secondaryContainer = isDark
        ? _SearchTokens.darkSecondaryContainer
        : _SearchTokens.lightSecondaryContainer;
    final Color tertiaryContainer = isDark
        ? _SearchTokens.darkTertiaryContainer
        : _SearchTokens.lightTertiaryContainer;
    final Color onTertiaryContainer = isDark
        ? _SearchTokens.darkOnTertiaryContainer
        : _SearchTokens.lightOnTertiaryContainer;
    final Color surfaceContainer = isDark
        ? _SearchTokens.darkSurfaceContainer
        : _SearchTokens.lightSurfaceContainer;
    final Color outlineVariant = isDark
        ? _SearchTokens.darkOutlineVariant
        : _SearchTokens.lightOutlineVariant;

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _SearchTokens.maxContentWidth,
            ),
            child: Column(
              children: [
                _SearchAppBar(
                  controller: _controller,
                  focusNode: _focusNode,
                  backLabel: AppLocalizations.string(locale, 'searchBack'),
                  placeholder:
                      AppLocalizations.string(locale, 'searchPlaceholder'),
                  clearLabel: AppLocalizations.string(locale, 'searchClear'),
                  isArabic: isArabic,
                  isRtl: isRtl,
                  background: background,
                  surface: surface,
                  onSurface: onSurface,
                  onSurfaceVariant: onSurfaceVariant,
                  outlineVariant: outlineVariant,
                  surfaceContainer: surfaceContainer,
                  onBackTap: () => Navigator.of(context).maybePop(),
                  onClearTap: _clearSearch,
                  onChanged: _onChanged,
                  onSubmitted: _onSubmitted,
                ),
                Expanded(
                  child: BlocBuilder<SearchCubit, SearchState>(
                    bloc: _cubit,
                    builder: (BuildContext context, SearchState state) {
                      if (state is SearchInitial) {
                        return SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterLg,
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterXl,
                          ),
                          child: NewslyEmptyState(
                            forcedLocale: widget.forcedLocale,
                            icon: Icons.search,
                            title: AppLocalizations.string(
                              locale,
                              'searchPromptTitle',
                            ),
                            message: AppLocalizations.string(
                              locale,
                              'searchPromptBody',
                            ),
                          ),
                        );
                      }

                      if (state is SearchLoading) {
                        return const SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterLg,
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterXl,
                          ),
                          child: NewslyLoadingState(
                            articleSkeletonCount: 2,
                            sourceSkeletonCount: 1,
                          ),
                        );
                      }

                      if (state is SearchError) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterLg,
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterXl,
                          ),
                          child: NewslyErrorState(
                            forcedLocale: widget.forcedLocale,
                            message: state.message,
                            onRetry: () => _cubit?.retry(),
                          ),
                        );
                      }

                      if (state is SearchEmpty) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterLg,
                            _SearchTokens.pageMargin,
                            _SearchTokens.gutterXl,
                          ),
                          child: _EmptySearchState(
                            title: AppLocalizations.string(
                              locale,
                              'searchEmptyTitle',
                            ),
                            body: AppLocalizations.string(
                              locale,
                              'searchEmptyBody',
                            ),
                            resetLabel: AppLocalizations.string(
                              locale,
                              'searchReset',
                            ),
                            isArabic: isArabic,
                            surface: surface,
                            surfaceContainer: surfaceContainer,
                            onSurface: onSurface,
                            onSurfaceVariant: onSurfaceVariant,
                            outlineVariant: outlineVariant,
                            buttonBg: primaryColor,
                            buttonHoverBg: secondaryHover,
                            buttonFg: onPrimaryColor,
                            onReset: _clearSearch,
                          ),
                        );
                      }

                      final SearchLoaded loaded = state as SearchLoaded;
                      return ListView(
                        controller: _scrollController,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          _SearchTokens.pageMargin,
                          _SearchTokens.gutterLg,
                          _SearchTokens.pageMargin,
                          _SearchTokens.gutterXl,
                        ),
                        children: [
                          Text(
                            AppLocalizations.searchResultsCount(
                              locale,
                              loaded.totalResults > 0
                                  ? loaded.totalResults
                                  : loaded.articles.length,
                              loaded.query,
                            ),
                            style: TextStyle(
                              fontFamily: isArabic ? null : 'Inter',
                              fontSize: 12,
                              height: isArabic ? 18 / 12 : 16 / 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: isArabic ? 0 : 0.2,
                              color: onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: _SearchTokens.gutterMd),
                          for (int i = 0; i < loaded.articles.length; i++) ...[
                            if (i > 0)
                              const SizedBox(height: _SearchTokens.gutter12),
                            _SearchResultCard(
                              article: loaded.articles[i],
                              useTertiaryBadge: i.isEven,
                              isArabic: isArabic,
                              surface: surface,
                              surfaceContainer: surfaceContainer,
                              onSurface: onSurface,
                              onSurfaceVariant: onSurfaceVariant,
                              primaryColor: primaryColor,
                              secondaryContainer: secondaryContainer,
                              tertiaryContainer: tertiaryContainer,
                              onTertiaryContainer: onTertiaryContainer,
                              outlineVariant: outlineVariant,
                              onTap: () =>
                                  _openArticle(context, loaded.articles[i]),
                            ),
                          ],
                          if (loaded.isLoadingMore) ...[
                            const SizedBox(height: _SearchTokens.gutterMd),
                            const Center(
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: _SearchTokens.accentOrange,
                                ),
                              ),
                            ),
                          ] else if (loaded.hasMore) ...[
                            const SizedBox(height: _SearchTokens.gutterMd),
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

class _SearchAppBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String backLabel;
  final String placeholder;
  final String clearLabel;
  final bool isArabic;
  final bool isRtl;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback onBackTap;
  final VoidCallback onClearTap;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  const _SearchAppBar({
    required this.controller,
    required this.focusNode,
    required this.backLabel,
    required this.placeholder,
    required this.clearLabel,
    required this.isArabic,
    required this.isRtl,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outlineVariant,
    required this.surfaceContainer,
    required this.onBackTap,
    required this.onClearTap,
    required this.onChanged,
    required this.onSubmitted,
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
        horizontal: _SearchTokens.pageMargin,
        vertical: _SearchTokens.gutter12,
      ),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: backLabel,
            child: Material(
              color: surface,
              shape: CircleBorder(
                side: BorderSide(color: outlineVariant, width: 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onBackTap,
                hoverColor: surfaceContainer,
                splashColor: surfaceContainer,
                child: SizedBox(
                  width: _SearchTokens.iconButtonSize,
                  height: _SearchTokens.iconButtonSize,
                  child: Icon(
                    isRtl ? Icons.arrow_forward : Icons.arrow_back,
                    size: 20,
                    color: onSurface,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: _SearchTokens.gutter12),
          Expanded(
            child: SizedBox(
              height: _SearchTokens.searchFieldHeight,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                textInputAction: TextInputAction.search,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
                style: TextStyle(
                  fontFamily: isArabic ? null : 'Inter',
                  fontSize: isArabic ? 15 : 14,
                  height: isArabic ? 26 / 15 : 21 / 14,
                  fontWeight: FontWeight.w400,
                  color: onSurface,
                ),
                decoration: InputDecoration(
                  hintText: placeholder,
                  hintStyle: TextStyle(
                    fontFamily: isArabic ? null : 'Inter',
                    fontSize: isArabic ? 15 : 14,
                    fontWeight: FontWeight.w400,
                    color: onSurfaceVariant,
                  ),
                  filled: true,
                  fillColor: surface,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: _SearchTokens.gutter12,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 20,
                    color: onSurfaceVariant,
                  ),
                  suffixIcon: controller.text.isEmpty
                      ? null
                      : Semantics(
                          button: true,
                          label: clearLabel,
                          child: IconButton(
                            onPressed: onClearTap,
                            icon: Icon(
                              Icons.close,
                              size: 18,
                              color: onSurfaceVariant,
                            ),
                            splashRadius: 18,
                          ),
                        ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(_SearchTokens.radiusMd),
                    borderSide: BorderSide(color: outlineVariant, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(_SearchTokens.radiusMd),
                    borderSide: const BorderSide(
                      color: _SearchTokens.accentOrange,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchResultCard extends StatefulWidget {
  final Article article;
  final bool useTertiaryBadge;
  final bool isArabic;
  final Color surface;
  final Color surfaceContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color primaryColor;
  final Color secondaryContainer;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color outlineVariant;
  final VoidCallback onTap;

  const _SearchResultCard({
    required this.article,
    required this.useTertiaryBadge,
    required this.isArabic,
    required this.surface,
    required this.surfaceContainer,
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
  State<_SearchResultCard> createState() => _SearchResultCardState();
}

class _SearchResultCardState extends State<_SearchResultCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    final Article article = widget.article;
    final String dateText =
        formatArticleDate(article.publishedAt, isArabic: widget.isArabic);
    final Color badgeBg = widget.useTertiaryBadge
        ? widget.tertiaryContainer
        : widget.secondaryContainer;
    final Color badgeFg = widget.useTertiaryBadge
        ? widget.onTertiaryContainer
        : widget.primaryColor;

    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_SearchTokens.radiusLg),
        side: BorderSide(
          color: _isHighlighted
              ? _SearchTokens.accentOrange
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
          padding: const EdgeInsets.all(_SearchTokens.gutter12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(_SearchTokens.radiusMd),
                child: NewsNetworkImage(
                  imageUrl: article.imageUrl,
                  width: _SearchTokens.thumbnailSize,
                  height: _SearchTokens.thumbnailSize,
                  fit: BoxFit.cover,
                  placeholderColor: widget.surfaceContainer,
                  iconColor: widget.onSurfaceVariant,
                  iconSize: 28,
                ),
              ),
              const SizedBox(width: _SearchTokens.gutter12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: _SearchTokens.gutterSm,
                              vertical: _SearchTokens.gutterXs,
                            ),
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(
                                _SearchTokens.radiusSm,
                              ),
                            ),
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
                                color: badgeFg,
                              ),
                            ),
                          ),
                        ),
                        if (dateText.isNotEmpty) ...[
                          const SizedBox(width: _SearchTokens.gutterXs),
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
                    const SizedBox(height: _SearchTokens.gutterXs),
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
                      const SizedBox(height: _SearchTokens.gutterXs),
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

class _EmptySearchState extends StatelessWidget {
  final String title;
  final String body;
  final String resetLabel;
  final bool isArabic;
  final Color surface;
  final Color surfaceContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outlineVariant;
  final Color buttonBg;
  final Color buttonHoverBg;
  final Color buttonFg;
  final VoidCallback onReset;

  const _EmptySearchState({
    required this.title,
    required this.body,
    required this.resetLabel,
    required this.isArabic,
    required this.surface,
    required this.surfaceContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outlineVariant,
    required this.buttonBg,
    required this.buttonHoverBg,
    required this.buttonFg,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: _SearchTokens.gutterMd),
      padding: const EdgeInsets.all(_SearchTokens.gutterXl),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(_SearchTokens.radiusLg),
        border: Border.all(color: outlineVariant, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: surfaceContainer,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.search_off,
              size: 28,
              color: onSurfaceVariant,
            ),
          ),
          const SizedBox(height: _SearchTokens.gutter12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: isArabic ? 16 : 18,
              height: 24 / (isArabic ? 16 : 18),
              fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
              letterSpacing: isArabic ? 0 : -0.1,
              color: onSurface,
            ),
          ),
          const SizedBox(height: _SearchTokens.gutter12),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: isArabic ? 15 : 14,
              height: isArabic ? 26 / 15 : 21 / 14,
              fontWeight: FontWeight.w400,
              color: onSurfaceVariant,
            ),
          ),
          const SizedBox(height: _SearchTokens.gutterMd),
          ElevatedButton(
            onPressed: onReset,
            style: ButtonStyle(
              minimumSize: const WidgetStatePropertyAll<Size>(
                Size(0, _SearchTokens.iconButtonSize),
              ),
              padding: const WidgetStatePropertyAll<EdgeInsets>(
                EdgeInsets.symmetric(horizontal: _SearchTokens.gutterLg),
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
                  borderRadius: BorderRadius.circular(_SearchTokens.radiusMd),
                ),
              ),
            ),
            child: Text(
              resetLabel,
              style: TextStyle(
                fontFamily: isArabic ? null : 'Inter',
                fontSize: isArabic ? 12 : 14,
                height: 18 / (isArabic ? 12 : 14),
                fontWeight: FontWeight.w600,
                letterSpacing: isArabic ? 0 : 0.1,
                color: buttonFg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
