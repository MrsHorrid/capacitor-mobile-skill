# Android Setup Guide

## Requirements

- Android Studio (latest version)
- Android SDK 33+ (API Level 33)
- Java 17 (included with Android Studio)

## Initial Configuration

### 1. Open in Android Studio

```bash
npx cap open android
```

### 2. Update App Configuration

In `android/app/build.gradle`:

```gradle
android {
    namespace "com.example.app"
    compileSdk 34
    
    defaultConfig {
        applicationId "com.example.app"
        minSdk 24
        targetSdk 34
        versionCode 1
        versionName "1.0.0"
    }
}
```

### 3. App Icons

Replace icons in:
`android/app/src/main/res/`

Folders (mipmap-xxxhdpi, mipmap-xxhdpi, etc.):
- mipmap-mdpi (48x48)
- mipmap-hdpi (72x72)
- mipmap-xhdpi (96x96)
- mipmap-xxhdpi (144x144)
- mipmap-xxxhdpi (192x192)

Also replace:
- `mipmap-anydpi-v26/ic_launcher_foreground.xml` (adaptive icon)
- `mipmap-anydpi-v26/ic_launcher_background.xml`

### 4. Splash Screen

In `android/app/src/main/res/drawable/splash.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@color/splash_background" />
    <item
        android:width="48dp"
        android:height="48dp"
        android:gravity="center"
        android:drawable="@mipmap/ic_launcher_foreground" />
</layer-list>
```

In `colors.xml`:

```xml
<color name="splash_background">#FFFFFF</color>
```

## Permissions

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<!-- Internet -->
<uses-permission android:name="android.permission.INTERNET" />

<!-- Camera -->
<uses-permission android:name="android.permission.CAMERA" />

<!-- Location -->
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />

<!-- Storage -->
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

## Build for Device

1. Enable Developer Options on Android device
2. Enable USB Debugging
3. Connect via USB
4. Select device in Android Studio
5. Click Run (green triangle)

## Build for Play Store

### 1. Generate Signing Keystore

```bash
keytool -genkey -v -keystore my-release-key.keystore -alias my-alias -keyalg RSA -keysize 2048 -validity 10000
```

### 2. Configure Signing

In `android/app/build.gradle`:

```gradle
android {
    signingConfigs {
        release {
            storeFile file("my-release-key.keystore")
            storePassword System.getenv("KEYSTORE_PASSWORD")
            keyAlias "my-alias"
            keyPassword System.getenv("KEY_ALIAS_PASSWORD")
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled false
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

### 3. Build Release

```bash
cd android
./gradlew assembleRelease
```

APK will be at: `android/app/build/outputs/apk/release/app-release.apk`

Or build AAB (for Play Store):

```bash
./gradlew bundleRelease
```

AAB will be at: `android/app/build/outputs/bundle/release/app-release.aab`

## Common Issues

### Gradle Sync Failed
- Check internet connection
- Try: File → Sync Project with Gradle Files

### Build Failed
- Clean project: Build → Clean Project
- Rebuild: Build → Rebuild Project

### App Not Installed
- Uninstall previous version first
- Check signing config for release builds

### White Screen
- Ensure `npx cap sync android` was run
- Check for JavaScript errors in Logcat
