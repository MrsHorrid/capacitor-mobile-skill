# Common Capacitor Plugins

## Official Plugins

### @capacitor/camera
Access device camera and photo library.

```bash
npm install @capacitor/camera
npx cap sync
```

```typescript
import { Camera, CameraResultType } from '@capacitor/camera'

const image = await Camera.getPhoto({
  quality: 90,
  allowEditing: true,
  resultType: CameraResultType.Uri
})
```

### @capacitor/push-notifications
Push notifications for iOS/Android.

```bash
npm install @capacitor/push-notifications
npx cap sync
```

### @capacitor/geolocation
GPS location services.

```bash
npm install @capacitor/geolocation
npx cap sync
```

```typescript
import { Geolocation } from '@capacitor/geolocation'

const coordinates = await Geolocation.getCurrentPosition()
```

### @capacitor/storage
Local storage (key-value pairs).

```bash
npm install @capacitor/storage
```

```typescript
import { Storage } from '@capacitor/storage'

await Storage.set({ key: 'user', value: JSON.stringify(user) })
const { value } = await Storage.get({ key: 'user' })
```

### @capacitor/share
Native share dialog.

```bash
npm install @capacitor/share
```

```typescript
import { Share } from '@capacitor/share'

await Share.share({
  title: 'Check out this app',
  text: 'Amazing app!',
  url: 'https://example.com',
  dialogTitle: 'Share with friends'
})
```

### @capacitor/splash-screen
Control splash screen.

```bash
npm install @capacitor/splash-screen
```

```typescript
import { SplashScreen } from '@capacitor/splash-screen'

// Hide splash screen
await SplashScreen.hide()

// Show splash screen
await SplashScreen.show({
  showDuration: 3000,
  autoHide: true
})
```

## Community Plugins

### @capacitor-community/stripe
Stripe payments integration.

```bash
npm install @capacitor-community/stripe
```

### @capacitor-firebase/authentication
Firebase Auth integration.

```bash
npm install @capacitor-firebase/authentication
```

### @capacitor/app-update
Check for app updates.

```bash
npm install @capacitor/app-update
```

## Plugin Installation Pattern

1. Install npm package:
   ```bash
   npm install @capacitor/plugin-name
   ```

2. Sync to native platforms:
   ```bash
   npx cap sync
   ```

3. Import and use in code:
   ```typescript
   import { PluginName } from '@capacitor/plugin-name'
   ```

4. For iOS: Run `pod install` if needed:
   ```bash
   cd ios/App && pod install
   ```

5. Rebuild native project

## Configuration

Some plugins require configuration in `capacitor.config.ts`:

```typescript
const config: CapacitorConfig = {
  plugins: {
    PushNotifications: {
      presentationOptions: ["badge", "sound", "alert"]
    },
    SplashScreen: {
      launchShowDuration: 3000,
      backgroundColor: "#ffffffff"
    }
  }
}
```
