# iOS Setup Guide

## Requirements

- macOS with Xcode 14+
- Apple Developer account ($99/year) for App Store distribution
- iOS 14+ deployment target

## Initial Configuration

### 1. Open in Xcode

```bash
npx cap open ios
```

### 2. Configure Signing

1. Select the project in navigator
2. Select "App" target
3. Go to "Signing & Capabilities" tab
4. Select your Team (Apple Developer account)
5. Bundle Identifier should match `capacitor.config.ts` appId

### 3. Update App Info

In `ios/App/App/Info.plist`:

```xml
<key>CFBundleDisplayName</key>
<string>Your App Name</string>
<key>CFBundleShortVersionString</key>
<string>1.0.0</string>
<key>CFBundleVersion</key>
<string>1</string>
```

### 4. App Icons

Replace icon files in:
`ios/App/App/Assets.xcassets/AppIcon.appiconset/`

Required sizes:
- 20pt (40x40, 60x60)
- 29pt (58x58, 87x87)
- 40pt (80x80, 120x120)
- 60pt (120x120, 180x180)
- 1024x1024 (App Store)

### 5. Splash Screen

Replace in:
`ios/App/App/Assets.xcassets/Splash.imageset/`

## Permissions

Add to `Info.plist` for common permissions:

```xml
<!-- Camera -->
<key>NSCameraUsageDescription</key>
<string>This app needs camera access</string>

<!-- Photos -->
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access</string>

<!-- Location -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs location access</string>

<!-- Microphone -->
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access</string>
```

## Build for Device

1. Connect iPhone via USB
2. Select device in Xcode (top toolbar)
3. Hit Run button
4. Trust developer on iPhone (Settings → General → VPN & Device Management)

## Build for App Store

1. Select "Any iOS Device (arm64)" as target
2. Product → Archive
3. Distribute App → App Store Connect
4. Upload

## Common Issues

### Signing Errors
- Ensure Apple Developer account is added to Xcode
- Bundle ID must be unique and match capacitor.config.ts

### Build Errors
- Clean build folder: Shift+Cmd+K
- Update CocoaPods: `cd ios/App && pod install`

### White Screen
- Check that web assets were synced: `npx cap sync ios`
- Verify webDir in capacitor.config.ts
