# Troubleshooting Capacitor

## Build Issues

### "Cannot find module '@capacitor/core'"
```bash
npm install
npx cap sync
```

### Next.js build fails
- Ensure `output: 'export'` is in next.config.js
- Check for server-side code (getServerSideProps won't work)
- Remove Image optimization: `images: { unoptimized: true }`

### iOS Build Fails
```bash
cd ios/App && pod install --repo-update
cd ../..
npx cap sync ios
```

### Android Build Fails
```bash
cd android
./gradlew clean
./gradlew build
cd ..
npx cap sync android
```

## Runtime Issues

### White Screen on App Launch
1. Check web assets were copied:
   ```bash
   npx cap sync
   ```
2. Check browser console for errors
3. Verify `webDir` in capacitor.config.ts matches build output

### Plugins Not Working
1. Ensure plugin is installed:
   ```bash
   npm list @capacitor/plugin-name
   ```
2. Sync to native platforms:
   ```bash
   npx cap sync
   ```
3. For iOS:
   ```bash
   cd ios/App && pod install
   ```

### HTTP Requests Failing
Add to `capacitor.config.ts`:
```typescript
server: {
  androidScheme: 'https',
  cleartext: true  // For HTTP (not HTTPS)
}
```

### CORS Errors
Configure API server to allow requests from:
- `capacitor://localhost` (iOS)
- `http://localhost` (Android)

## Development Issues

### Live Reload Not Working
Install `@capacitor/live-update` or use:
```bash
npx cap run ios --livereload
npx cap run android --livereload
```

### Changes Not Reflecting
Must rebuild and sync:
```bash
npm run build
npx cap copy  # or sync
```

### Environment Variables Not Working
- Must use `NEXT_PUBLIC_` prefix for client-side
- Or create `.env` in native project folders

## iOS Specific

### "Unable to find a destination matching the provided destination specifier"
- Open Xcode and let it download simulators
- Or specify device: `npx cap run ios --target='iPhone 15'`

### Signing Issues
- Check Apple Developer account in Xcode
- Ensure Bundle ID is unique
- Try: Product → Clean Build Folder

## Android Specific

### "Failed to install APK"
- Uninstall previous version from device
- Check if device has enough storage
- Try: `adb uninstall com.yourapp.id`

### Gradle Sync Issues
```bash
cd android
./gradlew --stop
./gradlew clean
./gradlew build --refresh-dependencies
```

### App Not Installing
- Check `minSdkVersion` matches device
- Check if app with same package exists
- Try different device/emulator

## Common Error Messages

### "net::ERR_CLEARTEXT_NOT_PERMITTED"
Add to `android/app/src/main/res/xml/network_security_config.xml`:
```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <domain-config cleartextTrafficPermitted="true">
        <domain includeSubdomains="true">localhost</domain>
        <domain includeSubdomains="true">your-api-domain.com</domain>
    </domain-config>
</network-security-config>
```

### "The resource could not be loaded"
Check that `npm run build` completed successfully before `npx cap sync`.

## Still Stuck?

1. Clean everything:
   ```bash
   rm -rf node_modules ios android
   npm install
   npx cap add ios
   npx cap add android
   npm run build
   npx cap sync
   ```

2. Check Capacitor versions match:
   ```bash
   npx cap --version
   npm list @capacitor/core
   ```

3. See official docs: https://capacitorjs.com/docs
