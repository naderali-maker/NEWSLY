import 'package:flutter/material.dart';
import 'package:newsly/core/localization/app_localizations.dart';
import 'package:newsly/core/settings/app_settings_scope.dart';

/// Design tokens matching the Stitch Navigation Drawer HTML reference.
class _DrawerTokens {
  static const Color primaryNavy = Color(0xFF172B4D);
  static const Color secondaryNavy = Color(0xFF243B5A);
  static const Color accentOrange = Color(0xFFF4A261);
  static const Color onHeaderPrimary = Color(0xFFFFFFFF);
  static const Color onHeaderMuted = Color(0xFFA1ACC1);

  // Light tokens
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF545F72);
  static const Color lightPrimary = Color(0xFF172B4D);
  static const Color lightSecondaryContainer = Color(0xFFEBF1FF);
  static const Color lightSurfaceContainer = Color(0xFFF0F3F8);
  static const Color lightOutlineVariant = Color(0xFFE6EAF0);

  // Dark tokens
  static const Color darkSurface = Color(0xFF111C2C);
  static const Color darkOnSurface = Color(0xFFEBF1FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA1ACC1);
  static const Color darkPrimary = Color(0xFFB4C7F1);
  static const Color darkSecondaryContainer = Color(0xFF1D3052);
  static const Color darkSurfaceContainer = Color(0xFF152030);
  static const Color darkSurfaceContainerHigh = Color(0xFF202A3B);
  static const Color darkOutlineVariant = Color(0xFF263142);

  static const double drawerWidth = 308.0;
  static const double pageMargin = 20.0;
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutter12 = 12.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double gutterXl = 32.0;
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double navItemMinHeight = 48.0;
}

/// NEWSLY Navigation Drawer matching the Google Stitch HTML reference.
class NewslyDrawer extends StatelessWidget {
  final VoidCallback? onAboutTap;

  const NewslyDrawer({
    super.key,
    this.onAboutTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppSettingsScope? settings = AppSettingsScope.maybeOf(context);
    final bool isDark = settings != null
        ? settings.themeMode == ThemeMode.dark
        : Theme.of(context).brightness == Brightness.dark;
    final Locale locale = settings?.locale ??
        Localizations.maybeLocaleOf(context) ??
        const Locale('en');
    final bool isArabic = locale.languageCode == 'ar';

    final Color surface =
        isDark ? _DrawerTokens.darkSurface : _DrawerTokens.lightSurface;
    final Color onSurface =
        isDark ? _DrawerTokens.darkOnSurface : _DrawerTokens.lightOnSurface;
    final Color onSurfaceVariant = isDark
        ? _DrawerTokens.darkOnSurfaceVariant
        : _DrawerTokens.lightOnSurfaceVariant;
    final Color activeColor =
        isDark ? _DrawerTokens.darkPrimary : _DrawerTokens.lightPrimary;
    final Color activeBg = isDark
        ? _DrawerTokens.darkSecondaryContainer
        : _DrawerTokens.lightSecondaryContainer;
    final Color surfaceContainer = isDark
        ? _DrawerTokens.darkSurfaceContainer
        : _DrawerTokens.lightSurfaceContainer;
    final Color selectedSegmentBg = isDark
        ? _DrawerTokens.darkSurfaceContainerHigh
        : _DrawerTokens.lightSurface;
    final Color outlineVariant = isDark
        ? _DrawerTokens.darkOutlineVariant
        : _DrawerTokens.lightOutlineVariant;

    return Drawer(
      width: _DrawerTokens.drawerWidth,
      backgroundColor: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: BorderSide(color: outlineVariant, width: 1),
      ),
      child: Column(
        children: [
          _DrawerHeader(
            appName: AppLocalizations.appName(locale),
            editionLabel: AppLocalizations.string(locale, 'drawerEdition'),
            closeLabel: AppLocalizations.string(locale, 'drawerCloseMenu'),
            isArabic: isArabic,
            onClose: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(_DrawerTokens.gutterMd),
                    child: Column(
                      children: [
                        _DrawerNavItem(
                          icon: Icons.home,
                          label: AppLocalizations.string(locale, 'drawerHome'),
                          isActive: true,
                          isArabic: isArabic,
                          activeBg: activeBg,
                          activeColor: activeColor,
                          inactiveColor: onSurface,
                          hoverBg: surfaceContainer,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(height: _DrawerTokens.gutterXs),
                        _DrawerNavItem(
                          icon: Icons.info_outline,
                          label: AppLocalizations.string(locale, 'drawerAbout'),
                          isActive: false,
                          isArabic: isArabic,
                          activeBg: activeBg,
                          activeColor: activeColor,
                          inactiveColor: onSurface,
                          hoverBg: surfaceContainer,
                          onTap: () {
                            Navigator.of(context).pop();
                            onAboutTap?.call();
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: _DrawerTokens.gutterMd,
                    ),
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: outlineVariant,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(_DrawerTokens.gutterMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _PreferenceGroup(
                          label: AppLocalizations.string(
                            locale,
                            'drawerAppearance',
                          ),
                          isArabic: isArabic,
                          labelColor: onSurfaceVariant,
                          containerBg: surfaceContainer,
                          children: [
                            _SegmentOption(
                              icon: Icons.light_mode,
                              label: AppLocalizations.string(
                                locale,
                                'drawerLight',
                              ),
                              isSelected: !isDark,
                              isArabic: isArabic,
                              selectedBg: selectedSegmentBg,
                              selectedColor: activeColor,
                              selectedBorder: outlineVariant,
                              unselectedColor: onSurfaceVariant,
                              onTap: () =>
                                  settings?.onThemeModeChanged(ThemeMode.light),
                            ),
                            _SegmentOption(
                              icon: Icons.dark_mode,
                              label: AppLocalizations.string(
                                locale,
                                'drawerDark',
                              ),
                              isSelected: isDark,
                              isArabic: isArabic,
                              selectedBg: selectedSegmentBg,
                              selectedColor: activeColor,
                              selectedBorder: outlineVariant,
                              unselectedColor: onSurfaceVariant,
                              onTap: () =>
                                  settings?.onThemeModeChanged(ThemeMode.dark),
                            ),
                          ],
                        ),
                        const SizedBox(height: _DrawerTokens.gutterLg),
                        _PreferenceGroup(
                          label: AppLocalizations.string(
                            locale,
                            'drawerLanguage',
                          ),
                          isArabic: isArabic,
                          labelColor: onSurfaceVariant,
                          containerBg: surfaceContainer,
                          children: [
                            _SegmentOption(
                              label: 'English',
                              isSelected: !isArabic,
                              isArabic: false,
                              selectedBg: selectedSegmentBg,
                              selectedColor: activeColor,
                              selectedBorder: outlineVariant,
                              unselectedColor: onSurfaceVariant,
                              onTap: () => settings
                                  ?.onLocaleChanged(const Locale('en')),
                            ),
                            _SegmentOption(
                              label: 'العربية',
                              isSelected: isArabic,
                              isArabic: true,
                              selectedBg: selectedSegmentBg,
                              selectedColor: activeColor,
                              selectedBorder: outlineVariant,
                              unselectedColor: onSurfaceVariant,
                              onTap: () => settings
                                  ?.onLocaleChanged(const Locale('ar')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _DrawerFooter(
            versionLabel: AppLocalizations.string(locale, 'drawerVersion'),
            readyLabel: AppLocalizations.string(locale, 'drawerFlutterReady'),
            isArabic: isArabic,
            borderColor: outlineVariant,
            textColor: onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  final String appName;
  final String editionLabel;
  final String closeLabel;
  final bool isArabic;
  final VoidCallback onClose;

  const _DrawerHeader({
    required this.appName,
    required this.editionLabel,
    required this.closeLabel,
    required this.isArabic,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _DrawerTokens.primaryNavy,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _DrawerTokens.pageMargin,
            vertical: _DrawerTokens.gutterXl,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _DrawerTokens.secondaryNavy,
                      borderRadius:
                          BorderRadius.circular(_DrawerTokens.radiusMd),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.newspaper,
                      size: 24,
                      color: _DrawerTokens.accentOrange,
                    ),
                  ),
                  const SizedBox(width: _DrawerTokens.gutter12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appName,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: isArabic ? 16 : 18,
                          height: 24 / (isArabic ? 16 : 18),
                          fontWeight: isArabic ? FontWeight.w600 : FontWeight.w700,
                          letterSpacing: isArabic ? 0 : -0.1,
                          color: _DrawerTokens.onHeaderPrimary,
                        ),
                      ),
                      Text(
                        editionLabel,
                        style: TextStyle(
                          fontFamily: isArabic ? null : 'Inter',
                          fontSize: 12,
                          height: isArabic ? 18 / 12 : 14 / 12,
                          fontWeight: isArabic ? FontWeight.w600 : FontWeight.w500,
                          letterSpacing: isArabic ? 0 : 0.3,
                          color: _DrawerTokens.onHeaderMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Semantics(
                button: true,
                label: closeLabel,
                child: Material(
                  color: Colors.transparent,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onClose,
                    hoverColor: _DrawerTokens.secondaryNavy,
                    splashColor: _DrawerTokens.secondaryNavy,
                    child: const SizedBox(
                      width: 36,
                      height: 36,
                      child: Icon(
                        Icons.close,
                        size: 20,
                        color: _DrawerTokens.onHeaderMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isArabic;
  final Color activeBg;
  final Color activeColor;
  final Color inactiveColor;
  final Color hoverBg;
  final VoidCallback onTap;

  const _DrawerNavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isArabic,
    required this.activeBg,
    required this.activeColor,
    required this.inactiveColor,
    required this.hoverBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color fg = isActive ? activeColor : inactiveColor;
    return Semantics(
      button: true,
      selected: isActive,
      child: Material(
        color: isActive ? activeBg : Colors.transparent,
        borderRadius: BorderRadius.circular(_DrawerTokens.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          hoverColor: isActive ? activeBg : hoverBg,
          splashColor: hoverBg,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: _DrawerTokens.navItemMinHeight,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: _DrawerTokens.gutterMd,
              ),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: fg),
                  const SizedBox(width: _DrawerTokens.gutter12),
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: isArabic ? 12 : 14,
                      height: 18 / (isArabic ? 12 : 14),
                      fontWeight: FontWeight.w600,
                      letterSpacing: isArabic ? 0 : 0.1,
                      color: fg,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PreferenceGroup extends StatelessWidget {
  final String label;
  final bool isArabic;
  final Color labelColor;
  final Color containerBg;
  final List<Widget> children;

  const _PreferenceGroup({
    required this.label,
    required this.isArabic,
    required this.labelColor,
    required this.containerBg,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _DrawerTokens.gutterSm,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: isArabic ? null : 'Inter',
              fontSize: 12,
              height: isArabic ? 18 / 12 : 16 / 12,
              fontWeight: FontWeight.w600,
              letterSpacing: isArabic ? 0 : 0.2,
              color: labelColor,
            ),
          ),
        ),
        const SizedBox(height: _DrawerTokens.gutterSm),
        Container(
          padding: const EdgeInsets.all(_DrawerTokens.gutterXs),
          decoration: BoxDecoration(
            color: containerBg,
            borderRadius: BorderRadius.circular(_DrawerTokens.radiusMd),
          ),
          child: Row(
            children: [
              Expanded(child: children[0]),
              const SizedBox(width: _DrawerTokens.gutterSm),
              Expanded(child: children[1]),
            ],
          ),
        ),
      ],
    );
  }
}

class _SegmentOption extends StatelessWidget {
  final IconData? icon;
  final String label;
  final bool isSelected;
  final bool isArabic;
  final Color selectedBg;
  final Color selectedColor;
  final Color selectedBorder;
  final Color unselectedColor;
  final VoidCallback onTap;

  const _SegmentOption({
    this.icon,
    required this.label,
    required this.isSelected,
    required this.isArabic,
    required this.selectedBg,
    required this.selectedColor,
    required this.selectedBorder,
    required this.unselectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color fg = isSelected ? selectedColor : unselectedColor;
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? selectedBg : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_DrawerTokens.radiusSm),
          side: isSelected
              ? BorderSide(color: selectedBorder, width: 1)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: _DrawerTokens.gutterSm,
              horizontal: _DrawerTokens.gutterXs,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: _DrawerTokens.gutterXs),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: isArabic ? null : 'Inter',
                      fontSize: 12,
                      height: isArabic ? 18 / 12 : 16 / 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: isArabic ? 0 : 0.2,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerFooter extends StatelessWidget {
  final String versionLabel;
  final String readyLabel;
  final bool isArabic;
  final Color borderColor;
  final Color textColor;

  const _DrawerFooter({
    required this.versionLabel,
    required this.readyLabel,
    required this.isArabic,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle style = TextStyle(
      fontFamily: isArabic ? null : 'Inter',
      fontSize: 12,
      height: isArabic ? 18 / 12 : 14 / 12,
      fontWeight: isArabic ? FontWeight.w600 : FontWeight.w500,
      letterSpacing: isArabic ? 0 : 0.3,
      color: textColor,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(_DrawerTokens.gutterMd),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(versionLabel, style: style),
              Text(readyLabel, style: style),
            ],
          ),
        ),
      ),
    );
  }
}
