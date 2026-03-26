---
name: capacitor-mobile
description: Convert Next.js web apps to native iOS/Android mobile apps using Capacitor. Install Capacitor, sync web builds, configure native projects, add plugins, and build for App Store/Play Store. Use when user wants to turn a Next.js/React web app into a mobile app, add native mobile features to a web app, build for iOS/Android stores, or needs Capacitor configuration help.
---

# Capacitor Mobile

Transform Next.js web applications into native iOS and Android mobile apps using Capacitor.

## When to Use

- Converting Next.js/React web apps to mobile apps
- Adding native mobile features (camera, push notifications, etc.)
- Building for App Store and Play Store distribution
- Creating hybrid apps with web + native capabilities

## Quick Start

### 1. Install Capacitor in Existing Next.js Project

```bash
npm install @capacitor/core @capacitor/cli
npm install @capacitor/ios @capacitor/android
npx cap init [app-name] [app-id]
```

### 2. Configure next.config.js for Static Export

```javascript
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',
  distDir: 'dist',
  images: {
    unoptimized: true
  }
}
module.exports = nextConfig
```

### 3. Build and Sync

```bash
npm run build
npx cap sync
```

### 4. Add Platforms

```bash
npx cap add ios
npx cap add android
```

### 5. Open in Native IDEs

```bash
npx cap open ios      # Opens Xcode
npx cap open android  # Opens Android Studio
```

## Common Workflows

### Initial Setup Workflow

1. Configure Next.js for static export
2. Install Capacitor core and platforms
3. Initialize Capacitor config
4. Build web assets
5. Sync to native platforms
6. Configure app icons and splash screens
7. Open in Xcode/Android Studio for final configuration

### Development Workflow

```bash
# Web development
npm run dev

# Build and sync to mobile
npm run build
npx cap sync

# Live reload on device (requires capacitor.config.ts setup)
npx cap run ios
npx cap run android
```

### Adding Native Plugins

```bash
# Install plugin
npm install @capacitor/camera

# Sync to native projects
npx cap sync
```

## Capacitor Configuration

### capacitor.config.ts

```typescript
import { CapacitorConfig } from '@capacitor/cli'

const config: CapacitorConfig = {
  appId: 'com.example.app',
  appName: 'MyApp',
  webDir: 'dist',
  server: {
    androidScheme: 'https'
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 3000,
      backgroundColor: '#ffffff'
    }
  }
}

export default config
```

## Environment Variables

Create `.env.local` for sensitive values:

```
NEXT_PUBLIC_API_URL=https://api.example.com
CAPACITOR_IOS_SCHEME=https
```

## Build Commands

| Command | Description |
|---------|-------------|
| `npm run build` | Build static Next.js site |
| `npx cap sync` | Sync web assets to native platforms |
| `npx cap copy` | Copy web assets only (faster) |
| `npx cap open ios` | Open iOS project in Xcode |
| `npx cap open android` | Open Android project in Studio |
| `npx cap run ios` | Run on iOS simulator/device |
| `npx cap run android` | Run on Android emulator/device |

## Publishing to Stores

### iOS App Store

1. Configure signing in Xcode (Apple Developer account required)
2. Archive build: Product → Archive
3. Upload to App Store Connect
4. Submit for review

### Android Play Store

1. Generate signing keystore
2. Configure build.gradle with signing config
3. Build release APK/AAB: Build → Generate Signed Bundle
4. Upload to Google Play Console

## Scripts

Use provided scripts for common tasks:

- `scripts/setup-capacitor.sh` — Full setup from scratch
- `scripts/add-plugins.sh` — Install common plugins
- `scripts/build-store.sh` — Build for store submission

## References

- [iOS Setup Guide](references/ios-setup.md)
- [Android Setup Guide](references/android-setup.md)
- [Common Plugins](references/plugins.md)
- [Troubleshooting](references/troubleshooting.md)

## Assets

- `assets/AppIcon-ios.zip` — iOS app icon template
- `assets/AppIcon-android.zip` — Android app icon template
- `assets/splash-screen-template.psd` — Splash screen template
