# LayaneTV

Built with AppForge AI

## Quick Start

### Option 1: Build Locally (Recommended)

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Run these commands:

```bash
flutter pub get
flutter build apk --release
```

3. Find your APK at: `build/app/outputs/flutter-apk/app-release.apk`

### Option 2: Build with GitHub Actions (Free)

1. Push this project to a GitHub repository
2. The included workflow will automatically build APK/AAB
3. Download from the Actions tab

### Option 3: Build with Codemagic (Free tier available)

1. Go to https://codemagic.io
2. Connect your repository
3. Build will start automatically

## Project Structure

- `lib/main.dart` - App entry point
- `lib/screens/` - All app screens
- `lib/widgets/` - Reusable widgets
- `lib/utils/` - Utilities and state management

## Signing for Play Store

1. Generate keystore:
```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. Create `android/key.properties`:
```
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=../upload-keystore.jks
```

3. Build AAB:
```bash
flutter build appbundle --release
```
