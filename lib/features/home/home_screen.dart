import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/widgets/news_network_image.dart';
import 'package:newsly/core/widgets/state_views.dart';
import 'package:newsly/core/di/news_dependencies_scope.dart';
import 'package:newsly/domain/entities/article.dart';
import 'package:newsly/features/home/cubit/featured_news_cubit.dart';
import 'package:newsly/features/home/widgets/newsly_drawer.dart';
import 'package:newsly/features/news/news_details_screen.dart';
import 'package:newsly/features/news/search_screen.dart';
import 'package:newsly/features/sources/sources_screen.dart';

/// Design tokens matching the Stitch Home Screen HTML reference.
class _HomeTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color secondaryNavy = Color(0xFF243B5A);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onAccentOrange = Color(0xFF172B4D);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFEBF1FF);
  static const Color tertiaryContainer = Color(0xFFFFEDE3);
  static const Color onTertiaryContainer = Color(0xFF4E2600);
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFF0F3F8);
  static const Color onSurfaceVariant = Color(0xFF545F72);
  static const Color outlineVariant = Color(0xFFE6EAF0);

  static const double maxContentWidth = 393.0;
  static const double pageMargin = 20.0;
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double gutterXl = 32.0;
  static const double iconButtonSize = 44.0;
  static const double categoryIconSize = 40.0;
  static const double featuredImageHeight = 144.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
}

class _NewsCategoryItem {
  final String id;
  final String titleKey;
  final String countKey;
  final IconData icon;

  const _NewsCategoryItem({
    required this.id,
    required this.titleKey,
    required this.countKey,
    required this.icon,
  });
}

/// NEWSLY Home Screen matching the Google Stitch editorial design.
class HomeScreen extends StatefulWidget {
  final Locale? forcedLocale;
  final VoidCallback? onMenuTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onFeaturedTap;
  final ValueChanged<String>? onCategoryTap;

  const HomeScreen({
    super.key,
    this.forcedLocale,
    this.onMenuTap,
    this.onSearchTap,
    this.onFeaturedTap,
    this.onCategoryTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FeaturedNewsCubit? _featuredCubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_featuredCubit == null) {
      _featuredCubit = FeaturedNewsCubit(
        NewsDependenciesScope.of(context).getFeaturedArticle,
      );
      _featuredCubit!.loadFeatured(category: 'technology');
    }
  }

  @override
  void dispose() {
    _featuredCubit?.close();
    super.dispose();
  }

  static const List<_NewsCategoryItem> _gridCategories = [
    _NewsCategoryItem(
      id: 'general',
      titleKey: 'categoryGeneral',
      countKey: 'categoryGeneralSources',
      icon: Icons.public,
    ),
    _NewsCategoryItem(
      id: 'business',
      titleKey: 'categoryBusiness',
      countKey: 'categoryBusinessSources',
      icon: Icons.trending_up,
    ),
    _NewsCategoryItem(
      id: 'entertainment',
      titleKey: 'categoryEntertainment',
      countKey: 'categoryEntertainmentSources',
      icon: Icons.movie,
    ),
    _NewsCategoryItem(
      id: 'health',
      titleKey: 'categoryHealth',
      countKey: 'categoryHealthSources',
      icon: Icons.health_and_safety,
    ),
    _NewsCategoryItem(
      id: 'science',
      titleKey: 'categoryScience',
      countKey: 'categoryScienceSources',
      icon: Icons.science,
    ),
    _NewsCategoryItem(
      id: 'sports',
      titleKey: 'categorySports',
      countKey: 'categorySportsSources',
      icon: Icons.sports_soccer,
    ),
  ];

  static const _NewsCategoryItem _featuredCategory = _NewsCategoryItem(
    id: 'technology',
    titleKey: 'categoryTechnology',
    countKey: 'categoryTechnologySources',
    icon: Icons.memory,
  );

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
        isDark ? const Color(0xFF081423) : _HomeTokens.background;
    final Color surface =
        isDark ? const Color(0xFF111C2C) : _HomeTokens.surface;
    final Color onBackground =
        isDark ? const Color(0xFFEBF1FF) : _HomeTokens.primaryNavy;
    final Color onSurfaceVariant =
        isDark ? const Color(0xFFA1ACC1) : _HomeTokens.onSurfaceVariant;
    final Color outlineVariant =
        isDark ? const Color(0xFF263142) : _HomeTokens.outlineVariant;
    final Color surfaceContainer =
        isDark ? const Color(0xFF152030) : _HomeTokens.surfaceContainer;
    final Color secondaryContainer =
        isDark ? const Color(0xFF1D3052) : _HomeTokens.secondaryContainer;
    final Color primaryIconColor =
        isDark ? const Color(0xFFB4C7F1) : _HomeTokens.primaryNavy;
    final Color tertiaryContainer =
        isDark ? const Color(0xFF4E2600) : _HomeTokens.tertiaryContainer;
    final Color onTertiaryContainer =
        isDark ? const Color(0xFFFFDCC4) : _HomeTokens.onTertiaryContainer;

    final Widget scaffold = Scaffold(
      backgroundColor: background,
      drawer: const NewslyDrawer(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: _HomeTokens.maxContentWidth,
            ),
            child: Column(
              children: [
                Builder(
                  builder: (BuildContext scaffoldContext) {
                    return _HomeAppBar(
                      appName: AppLocalizations.appName(locale),
                      menuLabel: AppLocalizations.string(locale, 'homeOpenMenu'),
                      searchLabel:
                          AppLocalizations.string(locale, 'homeSearchNews'),
                      background: background,
                      surface: surface,
                      onBackground: onBackground,
                      brandIconColor: isDark
                          ? _HomeTokens.accentOrange
                          : _HomeTokens.primaryNavy,
                      outlineVariant: outlineVariant,
                      surfaceContainer: surfaceContainer,
                      onMenuTap: widget.onMenuTap ??
                          () => Scaffold.of(scaffoldContext).openDrawer(),
                      onSearchTap: widget.onSearchTap ??
                          () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const SearchScreen(),
                              ),
                            );
                          },
                    );
                  },
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      _HomeTokens.pageMargin,
                      _HomeTokens.gutterLg,
                      _HomeTokens.pageMargin,
                      _HomeTokens.gutterXl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _WelcomeSection(
                          greeting: AppLocalizations.string(
                            locale,
                            isDark ? 'homeDarkGreeting' : 'homeGreeting',
                          ),
                          subtitle: AppLocalizations.string(
                            locale,
                            isDark ? 'homeDarkSubtitle' : 'homeSubtitle',
                          ),
                          isArabic: isArabic,
                          titleColor: onBackground,
                          subtitleColor: onSurfaceVariant,
                        ),
                        const SizedBox(height: _HomeTokens.gutterLg),
                        BlocBuilder<FeaturedNewsCubit, FeaturedNewsState>(
                          bloc: _featuredCubit,
                          builder: (
                            BuildContext context,
                            FeaturedNewsState state,
                          ) {
                            if (state is FeaturedNewsInitial ||
                                state is FeaturedNewsLoading) {
                              return const NewsCardSkeleton();
                            }
                            if (state is FeaturedNewsError) {
                              return NewslyErrorState(
                                forcedLocale: widget.forcedLocale,
                                message: state.message,
                                onRetry: () => _featuredCubit?.loadFeatured(),
                              );
                            }
                            if (state is FeaturedNewsEmpty) {
                              return NewslyEmptyState(
                                forcedLocale: widget.forcedLocale,
                                actionLabel: AppLocalizations.string(
                                  locale,
                                  'exploreSources',
                                ),
                                onAction: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const SourcesScreen(
                                        categoryId: 'technology',
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            final Article article =
                                (state as FeaturedNewsLoaded).article;
                            return _FeaturedEditorialCard(
                              badgeLabel: AppLocalizations.string(
                                locale,
                                'homeEditorsPick',
                              ),
                              title: article.title,
                              imageUrl: article.imageUrl,
                              actionLabel: AppLocalizations.string(
                                locale,
                                'homeReadBriefing',
                              ),
                              isArabic: isArabic,
                              isRtl: isRtl,
                              backgroundColor: isDark
                                  ? surfaceContainer
                                  : _HomeTokens.primaryNavy,
                              borderColor: isDark
                                  ? outlineVariant
                                  : _HomeTokens.secondaryNavy,
                              titleColor: isDark
                                  ? onBackground
                                  : _HomeTokens.onPrimary,
                              imageOpacity: isDark ? 0.80 : 0.85,
                              onTap: widget.onFeaturedTap ??
                                  () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => NewsDetailsScreen(
                                          article: article,
                                          categoryId: 'technology',
                                        ),
                                      ),
                                    );
                                  },
                            );
                          },
                        ),
                        const SizedBox(height: _HomeTokens.gutterLg),
                        _CategoriesSection(
                          locale: locale,
                          isArabic: isArabic,
                          isRtl: isRtl,
                          gridCategories: _gridCategories,
                          featuredCategory: _featuredCategory,
                          surface: surface,
                          titleColor: onBackground,
                          subtitleColor: onSurfaceVariant,
                          outlineVariant: outlineVariant,
                          secondaryContainer: secondaryContainer,
                          primaryIconColor: primaryIconColor,
                          tertiaryContainer: tertiaryContainer,
                          onTertiaryContainer: onTertiaryContainer,
                          onCategoryTap: widget.onCategoryTap ??
                              (String categoryId) {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SourcesScreen(
                                      categoryId: categoryId,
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

    if (widget.forcedLocale != null) {
      return Directionality(
        textDirection: textDirection,
        child: scaffold,
      );
    }
    return scaffold;
  }
}

class _HomeAppBar extends StatelessWidget {
  final String appName;
  final String menuLabel;
  final String searchLabel;
  final Color background;
  final Color surface;
  final Color onBackground;
  final Color brandIconColor;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback? onMenuTap;
  final VoidCallback? onSearchTap;

  const _HomeAppBar({
    required this.appName,
    required this.menuLabel,
    required this.searchLabel,
    required this.background,
    required this.surface,
    required this.onBackground,
    required this.brandIconColor,
    required this.outlineVariant,
    required this.surfaceContainer,
    required this.onMenuTap,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: background,
        border: Border(
          bottom: BorderSide(
            color: outlineVariant,
            width: 1,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: _HomeTokens.pageMargin,
        vertical: _HomeTokens.gutter12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _CircleIconButton(
            icon: Icons.menu,
            semanticLabel: menuLabel,
            surface: surface,
            iconColor: onBackground,
            outlineVariant: outlineVariant,
            surfaceContainer: surfaceContainer,
            onTap: onMenuTap,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.newspaper,
                size: 22,
                color: brandIconColor,
              ),
              const SizedBox(width: _HomeTokens.gutterSm),
              Text(
                appName,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  height: 24 / 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                  color: onBackground,
                ),
              ),
            ],
          ),
          _CircleIconButton(
            icon: Icons.search,
            semanticLabel: searchLabel,
            surface: surface,
            iconColor: onBackground,
            outlineVariant: outlineVariant,
            surfaceContainer: surfaceContainer,
            onTap: onSearchTap,
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final Color surface;
  final Color iconColor;
  final Color outlineVariant;
  final Color surfaceContainer;
  final VoidCallback? onTap;

  const _CircleIconButton({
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
          side: BorderSide(
            color: outlineVariant,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap ?? () {},
          hoverColor: surfaceContainer,
          splashColor: surfaceContainer,
          child: SizedBox(
            width: _HomeTokens.iconButtonSize,
            height: _HomeTokens.iconButtonSize,
            child: Icon(
              icon,
              size: 22,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeSection extends StatelessWidget {
  final String greeting;
  final String subtitle;
  final bool isArabic;
  final Color titleColor;
  final Color subtitleColor;

  const _WelcomeSection({
    required this.greeting,
    required this.subtitle,
    required this.isArabic,
    required this.titleColor,
    required this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: TextStyle(
            fontFamily: isArabic ? null : 'Inter',
            fontSize: isArabic ? 22 : 28,
            height: isArabic ? 32 / 22 : 34 / 28,
            fontWeight: FontWeight.w700,
            letterSpacing: isArabic ? 0 : -0.4,
            color: titleColor,
          ),
        ),
        const SizedBox(height: _HomeTokens.gutterXs),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: isArabic ? null : 'Inter',
            fontSize: isArabic ? 15 : 14,
            height: isArabic ? 26 / 15 : 21 / 14,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: subtitleColor,
          ),
        ),
      ],
    );
  }
}

class _FeaturedEditorialCard extends StatelessWidget {
  final String badgeLabel;
  final String title;
  final String? imageUrl;
  final String actionLabel;
  final bool isArabic;
  final bool isRtl;
  final Color backgroundColor;
  final Color borderColor;
  final Color titleColor;
  final double imageOpacity;
  final VoidCallback? onTap;

  const _FeaturedEditorialCard({
    required this.badgeLabel,
    required this.title,
    required this.imageUrl,
    required this.actionLabel,
    required this.isArabic,
    required this.isRtl,
    required this.backgroundColor,
    required this.borderColor,
    required this.titleColor,
    required this.imageOpacity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: badgeLabel,
      child: Material(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_HomeTokens.radiusLg),
          side: BorderSide(
            color: borderColor,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: _HomeTokens.featuredImageHeight,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Opacity(
                    opacity: imageOpacity,
                    child: NewsNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      placeholderColor: _HomeTokens.secondaryNavy,
                      iconColor: _HomeTokens.accentOrange,
                      iconSize: 48,
                      fallbackIcon: Icons.memory,
                    ),
                  ),
                  PositionedDirectional(
                    top: _HomeTokens.gutter12,
                    start: _HomeTokens.gutter12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: _HomeTokens.gutterSm,
                        vertical: _HomeTokens.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: _HomeTokens.accentOrange,
                        borderRadius: BorderRadius.circular(_HomeTokens.radiusSm),
                      ),
                      child: Text(
                        badgeLabel,
                        style: TextStyle(
                          fontFamily: isArabic ? null : 'Inter',
                          fontSize: 12,
                          height: isArabic ? 18 / 12 : 14 / 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: isArabic ? 0 : 0.3,
                          color: _HomeTokens.onAccentOrange,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(_HomeTokens.gutterMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: 16,
                      height: isArabic ? 24 / 16 : 22 / 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: _HomeTokens.gutterSm),
                  InkWell(
                    onTap: onTap ?? () {},
                    borderRadius: BorderRadius.circular(_HomeTokens.radiusSm),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            actionLabel,
                            style: TextStyle(
                              fontFamily: isArabic ? null : 'Inter',
                              fontSize: 12,
                              height: isArabic ? 18 / 12 : 16 / 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: isArabic ? 0 : 0.2,
                              color: _HomeTokens.accentOrange,
                            ),
                          ),
                          const SizedBox(width: _HomeTokens.gutterXs),
                          Icon(
                            isRtl ? Icons.arrow_back : Icons.arrow_forward,
                            size: 16,
                            color: _HomeTokens.accentOrange,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  final Locale locale;
  final bool isArabic;
  final bool isRtl;
  final List<_NewsCategoryItem> gridCategories;
  final _NewsCategoryItem featuredCategory;
  final Color surface;
  final Color titleColor;
  final Color subtitleColor;
  final Color outlineVariant;
  final Color secondaryContainer;
  final Color primaryIconColor;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final ValueChanged<String>? onCategoryTap;

  const _CategoriesSection({
    required this.locale,
    required this.isArabic,
    required this.isRtl,
    required this.gridCategories,
    required this.featuredCategory,
    required this.surface,
    required this.titleColor,
    required this.subtitleColor,
    required this.outlineVariant,
    required this.secondaryContainer,
    required this.primaryIconColor,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = [];
    for (int i = 0; i < gridCategories.length; i += 2) {
      if (i > 0) {
        rows.add(const SizedBox(height: _HomeTokens.gutter12));
      }
      final _NewsCategoryItem first = gridCategories[i];
      final _NewsCategoryItem second = gridCategories[i + 1];
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _CategoryCard(
                  icon: first.icon,
                  title: AppLocalizations.string(locale, first.titleKey),
                  subtitle: AppLocalizations.string(locale, first.countKey),
                  isArabic: isArabic,
                  surface: surface,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  outlineVariant: outlineVariant,
                  iconBg: secondaryContainer,
                  iconColor: primaryIconColor,
                  splashBase: tertiaryContainer,
                  onTap: () => onCategoryTap?.call(first.id),
                ),
              ),
              const SizedBox(width: _HomeTokens.gutter12),
              Expanded(
                child: _CategoryCard(
                  icon: second.icon,
                  title: AppLocalizations.string(locale, second.titleKey),
                  subtitle: AppLocalizations.string(locale, second.countKey),
                  isArabic: isArabic,
                  surface: surface,
                  titleColor: titleColor,
                  subtitleColor: subtitleColor,
                  outlineVariant: outlineVariant,
                  iconBg: secondaryContainer,
                  iconColor: primaryIconColor,
                  splashBase: tertiaryContainer,
                  onTap: () => onCategoryTap?.call(second.id),
                ),
              ),
            ],
          ),
        ),
      );
    }

    rows.add(const SizedBox(height: _HomeTokens.gutter12));
    rows.add(
      _WideCategoryCard(
        icon: featuredCategory.icon,
        title: AppLocalizations.string(locale, featuredCategory.titleKey),
        subtitle: AppLocalizations.string(locale, featuredCategory.countKey),
        isArabic: isArabic,
        isRtl: isRtl,
        surface: surface,
        titleColor: titleColor,
        subtitleColor: subtitleColor,
        outlineVariant: outlineVariant,
        iconBg: tertiaryContainer,
        iconColor: onTertiaryContainer,
        onTap: () => onCategoryTap?.call(featuredCategory.id),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              AppLocalizations.string(locale, 'homeBrowseCategories'),
              style: TextStyle(
                fontFamily: isArabic ? null : 'Inter',
                fontSize: isArabic ? 16 : 20,
                height: isArabic ? 24 / 16 : 26 / 20,
                fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
                letterSpacing: isArabic ? 0 : -0.2,
                color: titleColor,
              ),
            ),
            Text(
              AppLocalizations.string(locale, 'homeTopicsCount'),
              style: TextStyle(
                fontFamily: isArabic ? null : 'Inter',
                fontSize: 12,
                height: isArabic ? 18 / 12 : 14 / 12,
                fontWeight: FontWeight.w500,
                letterSpacing: isArabic ? 0 : 0.3,
                color: subtitleColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: _HomeTokens.gutter12),
        ...rows,
      ],
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isArabic;
  final Color surface;
  final Color titleColor;
  final Color subtitleColor;
  final Color outlineVariant;
  final Color iconBg;
  final Color iconColor;
  final Color splashBase;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isArabic,
    required this.surface,
    required this.titleColor,
    required this.subtitleColor,
    required this.outlineVariant,
    required this.iconBg,
    required this.iconColor,
    required this.splashBase,
    required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_HomeTokens.radiusLg),
        side: BorderSide(
          color: _isHighlighted
              ? _HomeTokens.accentOrange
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
        splashColor: widget.splashBase.withValues(alpha: 0.4),
        highlightColor: widget.splashBase.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.all(_HomeTokens.gutterMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: _HomeTokens.categoryIconSize,
                height: _HomeTokens.categoryIconSize,
                decoration: BoxDecoration(
                  color: widget.iconBg,
                  borderRadius: BorderRadius.circular(_HomeTokens.radiusMd),
                ),
                alignment: Alignment.center,
                child: Icon(
                  widget.icon,
                  size: 22,
                  color: widget.iconColor,
                ),
              ),
              const SizedBox(height: _HomeTokens.gutter12),
              Text(
                widget.title,
                style: TextStyle(
                  fontFamily: widget.isArabic ? null : 'Inter',
                  fontSize: 16,
                  height: widget.isArabic ? 24 / 16 : 22 / 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                  color: widget.titleColor,
                ),
              ),
              const SizedBox(height: _HomeTokens.gutterXs),
              Text(
                widget.subtitle,
                style: TextStyle(
                  fontFamily: widget.isArabic ? null : 'Inter',
                  fontSize: 12,
                  height: widget.isArabic ? 18 / 12 : 14 / 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: widget.isArabic ? 0 : 0.3,
                  color: widget.subtitleColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WideCategoryCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isArabic;
  final bool isRtl;
  final Color surface;
  final Color titleColor;
  final Color subtitleColor;
  final Color outlineVariant;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  const _WideCategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isArabic,
    required this.isRtl,
    required this.surface,
    required this.titleColor,
    required this.subtitleColor,
    required this.outlineVariant,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  @override
  State<_WideCategoryCard> createState() => _WideCategoryCardState();
}

class _WideCategoryCardState extends State<_WideCategoryCard> {
  bool _isHighlighted = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: widget.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_HomeTokens.radiusLg),
        side: BorderSide(
          color: _isHighlighted
              ? _HomeTokens.accentOrange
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
        splashColor: widget.iconBg.withValues(alpha: 0.4),
        highlightColor: widget.iconBg.withValues(alpha: 0.2),
        child: Padding(
          padding: const EdgeInsets.all(_HomeTokens.gutterMd),
          child: Row(
            children: [
              Container(
                width: _HomeTokens.categoryIconSize,
                height: _HomeTokens.categoryIconSize,
                decoration: BoxDecoration(
                  color: widget.iconBg,
                  borderRadius: BorderRadius.circular(_HomeTokens.radiusMd),
                ),
                alignment: Alignment.center,
                child: Icon(
                  widget.icon,
                  size: 22,
                  color: widget.iconColor,
                ),
              ),
              const SizedBox(width: _HomeTokens.gutter12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontFamily: widget.isArabic ? null : 'Inter',
                        fontSize: 16,
                        height: widget.isArabic ? 24 / 16 : 22 / 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                        color: widget.titleColor,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: TextStyle(
                        fontFamily: widget.isArabic ? null : 'Inter',
                        fontSize: 12,
                        height: widget.isArabic ? 18 / 12 : 14 / 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: widget.isArabic ? 0 : 0.3,
                        color: widget.subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                widget.isRtl ? Icons.chevron_left : Icons.chevron_right,
                size: 20,
                color: widget.subtitleColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
