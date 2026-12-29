# Splash Screen Design Update

## Changes to match Google Stitch HTML design reference

### 1. `lib/splash_screen.dart`
- **Brand mark**: Circular container (`secondary-navy #243B5A` with `dark-outline-variant #545F72` border) containing newspaper icon + orange accent dot (`accent-orange #F4A261`)
- **App name**: `NEWSLY` in `primary-navy #172B4D` with `Inter` font family
- **Tagline**: "Independent Journalism, Curated" in `dark-on-surface-variant #788397` (changed from "Your personalized news experience")
- **Loading indicator**: Dual-bar progress design - navy background with orange fill portion (replacing pulse animate)
- **Version**: `v1.0.0` in `dark-on-surface-variant #788397`

### 2. `flutter_native_splash.yaml`
- **All-platform color**: `#172B4D` (primary-navy)
- **Android 12+ color**: `#172B4D` (primary-navy)
- **Icon background color**: `#243B5A` (secondary-navy)
- **Image asset**: `assets/images/logo/newspaper_splash.svg`

### 3. `assets/images/logo/newspaper_splash.svg`
- Created circular logo matching the HTML brand mark design
- 320×320px SVG with circular background, border, newspaper icon, and orange accent dot

### 4. `pubspec.yaml`
- Added asset entry: `- assets/images/logo/newspaper_splash.svg`

### Design Tokens Used (from HTML)
| Token | HTML Value | Flutter Value |
|-------|-----------|---------------|
| primary-navy | `#172B4D` | `#172B4D` |
| secondary-navy | `#243B5A` | `#243B5A` |
| accent-orange | `#F4A261` | `#F4A261` |
| dark-outline-variant | `#545F72` | `#545F72` |
| dark-on-surface-variant | `#788397` | `#788397` |

### Preserved Functionality
- Onboarding flow via `_buildHome()` in `main.dart`
- Navigation routes (`AppRoutes.splash`, `AppRoutes.home`)
- All API, data, and unrelated screens untouched