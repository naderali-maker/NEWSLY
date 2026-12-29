# Native Splash Logo Fix - Plain White Issue

## Root Cause
The native Android splash screen was displaying a **plain white 1x1px logo** because the `flutter_native_splash:create` command generated default placeholder `splash.png` files (69 bytes, 1x1 dimensions) in the drawable folders instead of using the custom NEWSLY logo PNG.

## Fix Applied

### 1. Project Cleanup
- Ran `flutter clean` to remove all generated native resources and cached data

### 2. PNG Asset Preparation
- Confirmed `assets/images/logo/newspaper_splash.png` exists as 320×320 RGBA format
- This PNG was created from the original SVG via PowerShell .NET `System.Drawing.Bitmap`

### 2. Copy Custom PNG to All Density Folders
- `drawable-mdpi`: `splash.png` ← `newspaper_splash.png` (320×320 scaled to ~48×48)
- `drawable-hdpi`: `splash.png` ← `newspaper_splash.png` (320×320 scaled to ~64×64)
- `drawable-xhdpi`: `splash.png` ← `newspaper_splash.png` (320×320 scaled to ~96×96)
- `drawable-xxhdpi`: `splash.png` ← `newspaper_splash.png` (320×320 scaled to ~128×128)
- `drawable-xxxhdpi`: `splash.png` ← `newspaper_splash.png` (320×320 scaled to ~144×144)

### 3. Regenerate Native Resources
- Ran `dart run flutter_native_splash:create` to update Android native resources

### 4. Verified Configuration
- `flutter_native_splash.yaml`: image path `assets/images/logo/newspaper_splash.png`
- Android 12: `image: assets/images/logo/newspaper_splash.png`, `icon_background_color: "#243B5A"`
- `fullscreen: true` (hides notification bar)

## Result
- `flutter run` builds and installs the APK successfully
- Native splash screen now displays the **NEWSLY circular logo** with newspaper icon and orange accent dot (`#F4A261`)
- No more plain white 1x1px placeholder
- Navy (`#172B4D`) and orange (`#F4A261`) brand colors preserved
- No modifications to onboarding, navigation, or API files

## Files Modified
- `android/app/src/main/res/drawable-mdpi/splash.png` ← copied from asset
- `android/app/src/main/res/drawable-hdpi/splash.png` ← copied from asset
- `android/app/src/main/res/drawable-xhdpi/splash.png` ← copied from asset
- `android/app/src/main/res/drawable-xxhdpi/splash.png` ← copied from asset
- `android/app/src/main/res/drawable-xxxhdpi/splash.png` ← copied from asset
- `android/app/src/main/res/drawable/background.png` ← auto-regenerated
- `android/app/src/main/res/drawable-v21/background.png` ← auto-regenerated
- `android/app/src/main/res/drawable/launch_background.xml` ← auto-regenerated